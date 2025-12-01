import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mynotes/services/auth_service.dart';

class RegisterController extends GetxController {
  final AuthService _authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan password harus diisi',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (password.length < 8) {
      Get.snackbar(
        'Error',
        'Password minimal 8 karakter',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        'Error',
        'Password dan konfirmasi password tidak sama',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      final response = await _authService.register(
        email: email,
        password: password,
        name: name.isNotEmpty ? name : null,
      );

      // Check if user needs email confirmation
      if (response.user != null && response.session == null) {
        Get.snackbar(
          'Cek Email',
          'Registrasi berhasil! Silakan cek email untuk konfirmasi akun',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );
      } else {
        Get.snackbar(
          'Berhasil',
          'Registrasi berhasil! Silakan login',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }

      // Navigate to login
      Get.offNamed('/login');
    } catch (e) {
      String errorMessage = e.toString().replaceAll('Exception: ', '');

      // Handle specific errors
      if (errorMessage.contains('already registered') ||
          errorMessage.contains('already exists')) {
        errorMessage =
            'Email sudah terdaftar. Silakan login atau gunakan email lain';
      } else if (errorMessage.contains('Invalid email')) {
        errorMessage = 'Format email tidak valid';
      } else if (errorMessage.contains('fetch')) {
        errorMessage =
            'Gagal terhubung ke server. Cek koneksi internet atau disable email confirmation di Supabase';
      }

      Get.snackbar(
        'Error',
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
