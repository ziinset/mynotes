import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UbahPasswordController extends GetxController {
  // Text Editing Controllers
  final passwordLamaController = TextEditingController();
  final passwordBaruController = TextEditingController();
  final konfirmasiPasswordController = TextEditingController();

  // Observable untuk toggle visibility
  final obscurePasswordLama = true.obs;
  final obscurePasswordBaru = true.obs;
  final obscureKonfirmasi = true.obs;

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

  void savePassword() {
    // Validasi
    if (passwordLamaController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Password lama tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaruController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Password baru tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaruController.text.length < 8) {
      Get.snackbar(
        'Error',
        'Password baru minimal 8 karakter',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordBaruController.text != konfirmasiPasswordController.text) {
      Get.snackbar(
        'Error',
        'Konfirmasi password tidak sesuai',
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
      'Password berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF6C7AF0),
      colorText: Colors.white,
    );

    // Kembali ke halaman profil
    Get.back();
  }
}







