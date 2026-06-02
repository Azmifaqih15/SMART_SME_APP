import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  var name = "John Doe".obs;
  var email = "john@business.com".obs;

  // 🔥 FITUR BARU: Variabel Reaktif untuk Switch Face ID
  var isFaceIdEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();

    // 🔥 FITUR BARU: Baca status Face ID dari memori lokal (GetStorage)
    isFaceIdEnabled.value = box.read('isFaceIdEnabled') ?? false;

    // --- Logika Bawaan Anda ---
    if (Get.arguments != null) {
      if (Get.arguments['name'] != null) {
        name.value = Get.arguments['name'];
      }
      if (Get.arguments['email'] != null) {
        email.value = Get.arguments['email'];
      }
    }

    final storedName = box.read('name');
    final storedEmail = box.read('email');

    if (storedName != null && storedName is String && storedName.isNotEmpty) {
      name.value = storedName;
    }
    if (storedEmail != null &&
        storedEmail is String &&
        storedEmail.isNotEmpty) {
      email.value = storedEmail;
    }
  }

  // 🔥 FITUR BARU: Fungsi untuk menangani aksi toggle Face ID
  void toggleFaceId(bool value) {
    isFaceIdEnabled.value = value;
    box.write('isFaceIdEnabled', value); // Simpan pilihan ke GetStorage

    // Berikan umpan balik visual (opsional, agar user tahu pengaturannya tersimpan)
    Get.snackbar(
      'Keamanan Diperbarui',
      value
          ? 'Sistem otentikasi biometrik berhasil diaktifkan.'
          : 'Sistem otentikasi biometrik dinonaktifkan.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: value ? Colors.green : Colors.orange,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void editProfile() {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: name.value);
    final emailCtrl = TextEditingController(text: email.value);

    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.close),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: emailCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    validator: (v) {
                      final s = v?.trim() ?? '';
                      if (s.isEmpty) return 'Email is required';
                      if (!s.contains('@')) return 'Invalid email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        name.value = nameCtrl.text.trim();
                        email.value = emailCtrl.text.trim();
                        box.write('name', name.value);
                        box.write('email', email.value);
                        Get.back();
                        Get.snackbar(
                          'Saved',
                          'Profile updated successfully.',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Save'),
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ),
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void logout() {
    Get.offAllNamed(Routes.LOGIN);
  }

  void changePage(int index) {
    if (index == 4) return;

    switch (index) {
      case 0:
        Get.offAllNamed(Routes.DASHBOARD);
        break;

      case 1:
        Get.offAllNamed(Routes.INVENTORY);
        break;

      case 2:
        Get.toNamed(Routes.SCAN);
        break;

      case 3:
        Get.offAllNamed(Routes.MARKET);
        break;
    }
  }
}
