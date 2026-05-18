import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class RegisterController extends GetxController {
  final box = GetStorage();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Loading
  var isLoading = false.obs;

  // Show / Hide Password
  var isPasswordVisible = false.obs;

  // Checkbox Terms
  var isAgree = false.obs;

  // Toggle password visibility
  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Toggle checkbox
  void toggleAgree(bool? value) {
    isAgree.value = value ?? false;
  }

  void register() async {
    // Validasi field
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar("Error", "Semua field harus diisi");
      return;
    }

    // Validasi checkbox
    if (!isAgree.value) {
      Get.snackbar("Error", "Anda harus menyetujui Terms of Service");
      return;
    }

    isLoading.value = true;

    try {
      final existingEmail = box.read('email');
      if (existingEmail != null && existingEmail == emailController.text) {
        Get.snackbar(
          "Error",
          "Email ini sudah terdaftar. Silakan gunakan email lain atau login.",
        );
        return;
      }

      box.write('name', nameController.text);
      box.write('email', emailController.text);
      box.write('password', passwordController.text);
      box.write('isLogin', false);

      Get.snackbar(
        "Sukses",
        "Akun berhasil dibuat, silakan login",
      );

      Get.offNamed('/login');
    } catch (e) {
      Get.snackbar(
        "Error",
        "Terjadi kesalahan saat menyimpan data: $e",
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
    super.onClose();
  }
}
