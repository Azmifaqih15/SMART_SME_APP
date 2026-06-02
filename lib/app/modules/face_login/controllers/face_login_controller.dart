import 'package:get/get.dart';

class FaceLoginController extends GetxController {
  var isScanning = true.obs;

  @override
  void onInit() {
    super.onInit();
    startFaceScan();
  }

  void startFaceScan() async {
    // Memulai pemindaian
    isScanning.value = true;

    // TODO: Di sinilah Anda memanggil AuthService.verifyFace() dengan model Python/TFLite nantinya.
    // Untuk sekarang, kita simulasi proses scanning selama 3 detik.
    await Future.delayed(const Duration(seconds: 3));

    // Jika sukses, arahkan ke Dashboard
    Get.snackbar(
      "Verifikasi Berhasil",
      "Wajah dikenali. Mengalihkan ke sistem...",
      snackPosition: SnackPosition.TOP,
    );

    Get.offAllNamed('/dashboard');
  }

  void cancelScan() {
    // Membatalkan scan dan kembali ke halaman login utama
    Get.back();
  }
}
