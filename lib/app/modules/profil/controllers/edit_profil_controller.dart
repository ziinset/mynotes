import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mynotes/services/auth_service.dart';
import 'package:mynotes/app/modules/profil/controllers/profil_controller.dart';

class EditProfilController extends GetxController {
  final AuthService _authService = AuthService();

  final namaController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    final user = _authService.currentUser;
    if (user != null) {
      namaController.text = user.userMetadata?['name'] ?? '';
    }
  }

  @override
  void onClose() {
    namaController.dispose();
    super.onClose();
  }

  Future<void> saveProfile() async {
    final name = namaController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        'Error',
        'Nama tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      await _authService.updateProfile(name: name);

      // Refresh profil data before going back
      if (Get.isRegistered<ProfilController>()) {
        await Get.find<ProfilController>().loadUserData();
      }

      // Go back to profil page
      Get.back();

      // Show success message after navigation
      Get.snackbar(
        'Berhasil',
        'Informasi pribadi berhasil diperbarui',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF6C7AF0),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      String errorMessage = e.toString().replaceAll('Exception: ', '');
      Get.snackbar(
        'Error',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
