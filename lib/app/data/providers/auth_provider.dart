import 'package:get/get.dart';

class AuthProvider extends GetConnect {
  // 👇 ALAMAT ASLI BACKEND LOKAL LAPTOPMU
  final String _baseUrl = 'http://192.168.1.4:8000/api/v1/auth';

  // Fungsi Login ke Server
  Future<Response> login(String email, String password) =>
      post('$_baseUrl/login', {'email': email, 'password': password});

  // Fungsi Register ke Server
  Future<Response> register(String name, String email, String password) => post(
      '$_baseUrl/register',
      {'name': name, 'email': email, 'password': password});
}
