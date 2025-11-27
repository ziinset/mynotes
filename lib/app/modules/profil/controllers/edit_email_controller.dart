import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditEmailController extends GetxController {
  // Text Editing Controllers
  final emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Load initial data (bisa dari shared preferences, API, dll)
    emailController.text = 'goldaibangun21@gmail.com';
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  void saveEmail() {
    // Validasi
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (!emailController.text.contains('@') ||
        !emailController.text.contains('.')) {
      Get.snackbar(
        'Error',
        'Email tidak valid',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Simpan data (bisa ke shared preferences, API, dll)
    // Untuk sekarang hanya tampilkan success message
    Get.snackbar(
      'Berhasil',
      'Email berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF6C7AF0),
      colorText: Colors.white,
    );

    // Kembali ke halaman profil
    Get.back();
  }
}






