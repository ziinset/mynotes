import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mynotes/services/auth_service.dart';
import 'package:mynotes/app/modules/profil/controllers/profil_controller.dart';

class EditEmailController extends GetxController {
  final AuthService _authService = AuthService();

  final emailController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    final user = _authService.currentUser;
    if (user != null) {
      emailController.text = user.email ?? '';
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> saveEmail() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar(
        'Error',
        'Email tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      Get.snackbar(
        'Error',
        'Email tidak valid',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Check if email is the same
    if (email == _authService.currentUser?.email) {
      Get.snackbar(
        'Info',
        'Email tidak ada perubahan',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      await _authService.updateEmail(email);

      // Refresh profil data before going back
      if (Get.isRegistered<ProfilController>()) {
        await Get.find<ProfilController>().loadUserData();
      }

      // Go back to profil page
      Get.back();

      // Show success message after navigation
      Get.snackbar(
        'Berhasil',
        'Email berhasil diperbarui. Silakan cek email baru untuk konfirmasi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF6C7AF0),
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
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
