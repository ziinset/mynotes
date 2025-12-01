import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mynotes/services/auth_service.dart';
import 'package:mynotes/services/user_service.dart';
import 'package:mynotes/app/data/models/user_model.dart';

class ProfilController extends GetxController {
  final AuthService _authService = AuthService();
  final UserService _userService = UserService();

  final isLoading = false.obs;
  final userName = ''.obs;
  final userEmail = ''.obs;
  final userPhoto = ''.obs;
  final Rx<UserModel?> userProfile = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;

      // Try to get from database
      final profile = await _userService.getCurrentUserProfile();
      if (profile != null) {
        userProfile.value = profile;
        userName.value = profile.nama ?? '';
        userEmail.value = profile.email;
        userPhoto.value = profile.fotoProfil ?? '';
      } else {
        // Profile not in database, try to sync from auth
        final syncedProfile = await _userService.syncCurrentUser();
        if (syncedProfile != null) {
          userProfile.value = syncedProfile;
          userName.value = syncedProfile.nama ?? '';
          userEmail.value = syncedProfile.email;
          userPhoto.value = syncedProfile.fotoProfil ?? '';
        } else {
          // Final fallback to auth.users
          final user = _authService.currentUser;
          if (user != null) {
            userEmail.value = user.email ?? '';
            userName.value = user.userMetadata?['name'] ?? '';
          }
        }
      }
    } catch (e) {
      // Fallback to auth.users on error
      final user = _authService.currentUser;
      if (user != null) {
        userEmail.value = user.email ?? '';
        userName.value = user.userMetadata?['name'] ?? '';
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      await _authService.logout();

      Get.snackbar(
        'Berhasil',
        'Logout berhasil',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigate to login
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar(
        'Error',
        'Logout gagal: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
