import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mynotes/services/user_service.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final UserService _userService = UserService();

  String? get _emailRedirectTo {
    if (kIsWeb) {
      final origin = Uri.base.origin;
      return origin.isEmpty ? null : origin;
    }
    return null;
  }

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  // Check if email is confirmed
  bool get isEmailConfirmed {
    final user = currentUser;
    if (user == null) return false;
    return user.emailConfirmedAt != null;
  }

  // Get current email
  String? get currentEmail => currentUser?.email;

  // Register with email and password
  Future<AuthResponse> register({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: name != null ? {'name': name} : null,
        emailRedirectTo: _emailRedirectTo,
      );

      // Note: User profile akan otomatis dibuat via trigger di database
      // Tapi kita bisa manual create juga kalau trigger belum jalan
      if (response.user != null) {
        try {
          await _userService.createUserProfile(
            userId: response.user!.id,
            email: email,
            nama: name,
          );
        } catch (e) {
          // Ignore error jika sudah ada (dari trigger)
          print('Profile creation: ${e.toString()}');
        }
      }

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }

  // Login with email and password
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } on AuthException catch (e) {
      // Handle specific auth errors
      if (e.message.contains('Invalid login credentials')) {
        throw Exception('Email atau password salah');
      } else if (e.message.contains('Email not confirmed')) {
        throw Exception('Email belum dikonfirmasi. Cek inbox email kamu');
      }
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      rethrow;
    }
  }

  // Update user profile
  Future<UserResponse> updateProfile({
    String? name,
    Map<String, dynamic>? data,
  }) async {
    try {
      // Update auth.users metadata
      final response = await _supabase.auth.updateUser(
        UserAttributes(data: {if (name != null) 'name': name, ...?data}),
      );

      // Update public.users table
      if (name != null) {
        await _userService.updateUserProfile(nama: name);
      }

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }

  // Update email
  Future<UserResponse> updateEmail(String newEmail) async {
    try {
      // Update auth.users email
      final response = await _supabase.auth.updateUser(
        UserAttributes(email: newEmail),
        emailRedirectTo: _emailRedirectTo,
      );

      // Only update public.users if auth update successful
      // AND user session is still valid (email confirmed)
      if (response.user != null) {
        try {
          await _userService.updateUserProfile(email: newEmail);
        } catch (e) {
          // If database update fails, log but don't throw
          // Auth email is already updated, database will sync later
          print('Database update failed: $e');
        }
      }

      return response;
    } on AuthException catch (e) {
      final msg = e.message.toLowerCase();
      if (msg.contains('already registered') ||
          msg.contains('already exists')) {
        throw Exception('Email sudah digunakan');
      }
      if (msg.contains('redirect') || msg.contains('url')) {
        throw Exception(
          'Update email gagal. Tambahkan Site URL / Additional Redirect URLs di Supabase (Authentication > URL Configuration) sesuai origin aplikasi kamu',
        );
      }
      if (msg.contains('invalid email')) {
        throw Exception('Format email tidak valid');
      }
      if (msg.contains('email not confirmed')) {
        throw Exception('Email lama belum dikonfirmasi');
      }
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }

  // Update password
  Future<UserResponse> updatePassword(String newPassword) async {
    try {
      final response = await _supabase.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }

  // Verify current password by attempting to sign in
  Future<bool> verifyPassword(String password) async {
    try {
      final email = currentUser?.email;
      if (email == null) {
        throw Exception('User tidak ditemukan');
      }

      await _supabase.auth.signInWithPassword(email: email, password: password);
      return true;
    } on AuthException catch (e) {
      if (e.message.contains('Invalid login credentials')) {
        return false;
      }
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: ${e.toString()}');
    }
  }
}
