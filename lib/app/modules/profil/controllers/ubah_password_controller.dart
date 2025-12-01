import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mynotes/services/auth_service.dart';
import 'package:mynotes/app/modules/profil/controllers/profil_controller.dart';

class UbahPasswordController extends GetxController {
  final AuthService _authService = AuthService();

  final passwordLamaController = TextEditingController();
  final passwordBaruController = TextEditingController();
  final konfirmasiPasswordController = TextEditingController();

  final obscurePasswordLama = true.obs;
  final obscurePasswordBaru = true.obs;
  final obscureKonfirmasi = true.obs;
  final isLoading = false.obs;

  void togglePasswordLamaVisibility() {
    obscurePasswordLama.value = !obscurePasswordLama.value;
  }

  void togglePasswordBaruVisibility() {
    obscurePasswordBaru.value = !obscurePasswordBaru.value;
  }

  void toggleKonfirmasiVisibility() {
    obscureKonfirmasi.value = !obscureKonfirmasi.value;
  }

  @override
  void onClose() {
    passwordLamaController.dispose();
    passwordBaruController.dispose();
    konfirmasiPasswordController.dispose();
    super.onClose();
  }

  Future<void> savePassword() async {
    final passwordLama = passwordLamaController.text.trim();
    final passwordBaru = passwordBaruController.text.trim();
    final konfirmasiPassword = konfirmasiPasswordController.text.trim();

    if (passwordLama.isEmpty) {
      Get.snackbar(
        'Error',
        'Password lama tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaru.isEmpty) {
      Get.snackbar(
        'Error',
        'Password baru tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaru.length < 8) {
      Get.snackbar(
        'Error',
        'Password baru minimal 8 karakter',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaru != konfirmasiPassword) {
      Get.snackbar(
        'Error',
        'Konfirmasi password tidak sesuai',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordLama == passwordBaru) {
      Get.snackbar(
        'Error',
        'Password baru tidak boleh sama dengan password lama',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      // Verify old password
      final isValid = await _authService.verifyPassword(passwordLama);
      if (!isValid) {
        Get.snackbar(
          'Error',
          'Password lama tidak sesuai',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Update to new password
      await _authService.updatePassword(passwordBaru);

      // Refresh profil data (optional, password tidak ditampilkan)
      if (Get.isRegistered<ProfilController>()) {
        await Get.find<ProfilController>().loadUserData();
      }

      // Go back to profil page
      Get.back();

      // Show success message after navigation
      Get.snackbar(
        'Berhasil',
        'Password berhasil diperbarui',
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
