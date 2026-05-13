// lib/services/auth_service.dart
// Langkah 3: Membangun Koneksi (Auth Service)
// Target: POST ke dummyjson.com/auth/login

import 'package:dio/dio.dart';
import 'user_session.dart';

class AuthService {
  // BaseOptions: mendefinisikan rute utama (URL) & batas waktu (Timeout)
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  final UserSession _session = UserSession();

  // POST Method: kirim username & password ke API
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      // Kirim kredensial dalam body JSON
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 30,
        },
      );

      // Simpan data ke Singleton Session
      _session.saveSession(response.data);

      return {
        'success': true,
        'data': response.data,
      };
    } on DioException catch (e) {
      // Error Handling: Status 401 & error jaringan
      String errorMessage;

      if (e.response != null) {
        final statusCode = e.response!.statusCode;
        if (statusCode == 400 || statusCode == 401) {
          errorMessage = 'Username atau password salah.';
        } else {
          errorMessage = 'Server error (${statusCode}). Coba lagi nanti.';
        }
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Koneksi timeout. Periksa internet Anda.';
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = 'Tidak dapat terhubung ke server.';
      } else {
        errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
      }

      return {
        'success': false,
        'message': errorMessage,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan tidak terduga.',
      };
    }
  }

  // Logout: bersihkan semua data session
  void logout() {
    _session.clearSession();
  }
}
