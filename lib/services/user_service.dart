import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:mynotes/app/data/models/user_model.dart';

class UserService {
  final SupabaseClient _supabase = Supabase.instance.client;
  String? get _uid => _supabase.auth.currentUser?.id;

  // Get current user profile from database
  Future<UserModel?> getCurrentUserProfile() async {
    try {
      if (_uid == null) return null;

      final response = await _supabase
          .from('users')
          .select()
          .eq('id_users', _uid!)
          .maybeSingle();

      if (response == null) {
        // User profile doesn't exist in database yet
        // Try to create it from auth.users data
        final authUser = _supabase.auth.currentUser;
        if (authUser != null) {
          return await createUserProfile(
            userId: authUser.id,
            email: authUser.email ?? '',
            nama: authUser.userMetadata?['name'] as String?,
          );
        }
        return null;
      }

      return UserModel.fromJson(response);
    } catch (e) {
      // Return null instead of throwing to allow fallback
      return null;
    }
  }

  // Create user profile (dipanggil saat register)
  // Note: Ini sebenarnya otomatis via trigger, tapi bisa manual juga
  Future<UserModel> createUserProfile({
    required String userId,
    required String email,
    String? nama,
    String? fotoProfil,
  }) async {
    try {
      final data = {
        'id_users': userId,
        'email': email,
        'nama': nama,
        'foto_profil': fotoProfil,
      };

      final response = await _supabase
          .from('users')
          .upsert(data, onConflict: 'id_users')
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      throw Exception('Gagal membuat profil: ${e.toString()}');
    }
  }

  // Update user profile
  Future<UserModel> updateUserProfile({
    String? nama,
    String? email,
    String? fotoProfil,
  }) async {
    try {
      if (_uid == null) {
        throw Exception('User tidak ditemukan');
      }

      final authEmail = _supabase.auth.currentUser?.email;
      final effectiveEmail = email ?? authEmail;
      if (effectiveEmail == null) {
        throw Exception('Email tidak ditemukan');
      }

      final data = <String, dynamic>{
        'id_users': _uid!,
        'email': effectiveEmail,
        if (nama != null) 'nama': nama,
        if (fotoProfil != null) 'foto_profil': fotoProfil,
      };

      final response = await _supabase
          .from('users')
          .upsert(data, onConflict: 'id_users')
          .select()
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      throw Exception('Gagal update profil: ${e.toString()}');
    }
  }

  // Upload profile picture from bytes
  Future<String> uploadProfilePicture(Uint8List fileBytes) async {
    try {
      if (_uid == null) {
        throw Exception('User tidak ditemukan');
      }

      final fileName = '${_uid}-${DateTime.now().millisecondsSinceEpoch}.jpg';
      final storagePath = 'profile_pictures/$fileName';

      await _supabase.storage
          .from('avatars')
          .uploadBinary(
            storagePath,
            fileBytes,
            fileOptions: const FileOptions(upsert: true),
          );

      final publicUrl = _supabase.storage
          .from('avatars')
          .getPublicUrl(storagePath);

      return publicUrl;
    } catch (e) {
      throw Exception('Gagal upload foto: ${e.toString()}');
    }
  }

  // Delete user profile
  Future<void> deleteUserProfile() async {
    try {
      if (_uid == null) {
        throw Exception('User tidak ditemukan');
      }

      await _supabase.from('users').delete().eq('id_users', _uid!);
    } catch (e) {
      throw Exception('Gagal hapus profil: ${e.toString()}');
    }
  }

  // Sync current auth user to database (for existing users)
  Future<UserModel?> syncCurrentUser() async {
    try {
      final authUser = _supabase.auth.currentUser;
      if (authUser == null) return null;

      // Check if already exists
      final existing = await _supabase
          .from('users')
          .select()
          .eq('id_users', authUser.id)
          .maybeSingle();

      if (existing != null) {
        return UserModel.fromJson(existing);
      }

      // Create new profile from auth data
      return await createUserProfile(
        userId: authUser.id,
        email: authUser.email ?? '',
        nama: authUser.userMetadata?['name'] as String?,
      );
    } catch (e) {
      return null;
    }
  }
}
