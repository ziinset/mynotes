import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfilController extends GetxController {
  // Text Editing Controllers
  final namaController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Load initial data (bisa dari shared preferences, API, dll)
    namaController.text = 'Goldai Tidur';
    emailController.text = 'goldaibangun21@gmail.com';
  }

  @override
  void onClose() {
    namaController.dispose();
    emailController.dispose();
    super.onClose();
  }

  void saveProfile() {
    // Validasi
    if (namaController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Nama tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (emailController.text.isEmpty || !emailController.text.contains('@')) {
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
      'Informasi pribadi berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF6C7AF0),
      colorText: Colors.white,
    );

    // Kembali ke halaman profil
    Get.back();
  }
}
