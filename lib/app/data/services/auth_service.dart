import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:get_storage/get_storage.dart'; // ⚠️ Tambahkan import ini

class AuthService extends GetConnect {
  final LocalAuthentication auth = LocalAuthentication();
  final box =
      GetStorage(); // Inisialisasi local storage untuk menyimpan Token JWT

  @override
  void onInit() {
    // --- KETENTUAN UTS WEB SERVICE & JARINGAN LOKAL (FIXED IP) ---
    baseUrl = 'http://192.168.1.4:8000/api/v1';

    // Proteksi UTS Web Service
    timeout = const Duration(seconds: 10);
    httpClient.defaultContentType = "application/json";

    // 🛡️ IMPLEMENTASI KEAMANAN JARINGAN (JWT Injection)
    // Ini akan otomatis menempelkan token ke setiap request API yang kamu buat ke depannya
    httpClient.addRequestModifier<dynamic>((request) {
      String? token = box.read('access_token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
        print(
            "🔒 [Keamanan Jaringan] Token Bearer disisipkan ke request otomatis!");
      }
      return request;
    });

    super.onInit();
  }

  /// 1. HTTP POST Request Ke FastAPI (Matkul: Web Service)
  Future<Response> loginUser(String email, String password) async {
    final body = {
      "email": email,
      "password": password,
    };

    print("Menembak API via Wi-Fi Lokal ke: $baseUrl/auth/login");
    return await post('/auth/login', body);
  }

  /// 🛡️ FUNGSI BARU: Menyimpan token setelah login sukses (Keamanan Data)
  void saveToken(String token) {
    box.write('access_token', token);
    print(
        "💾 [Keamanan Data] JWT Token berhasil disimpan di local storage HP!");
  }

  /// FUNGSI BARU: Menghapus token saat user Logout
  void logout() {
    box.remove('access_token');
    print("🚪 Logout: Token JWT telah dihapus.");
  }

  /// 2. Autentikasi Biometrik Hardware (Matkul: Keamanan Data)
  Future<bool> authenticateBiometric() async {
    try {
      bool canCheckBiometrics = await auth.canCheckBiometrics;
      bool isDeviceSupported = await auth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        Get.snackbar("Info", "Perangkat ini tidak mendukung fitur biometrik");
        return false;
      }

      if (kIsWeb) return false;

      return await auth.authenticate(
        localizedReason: 'Scan wajah atau sidik jari untuk masuk ke Smart-SME',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          useErrorDialogs: true,
        ),
      );
    } catch (e) {
      print("Error Sensor Biometrik: $e");
      return false;
    }
  }
}
