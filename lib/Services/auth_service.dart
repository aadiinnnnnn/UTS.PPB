import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final String baseUrl = "http://192.168.100.41/apotek_api";

  // --- REGISTER ---
  Future<bool> register(String fullName, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/register.php"),
        body: {
          "full_name": fullName,
          "email": email,
          "password": password,
        },
      );
      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      print("Error Register: $e");
      return false;
    }
  }

  // --- LOGIN ---
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login.php"),
        body: {
          "email": email,
          "password": password,
        },
      );
      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        // Simpan sesi user ke HP
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('is_login', true);
        await prefs.setString('user_id', data['user_id'].toString());
        await prefs.setString('full_name', data['full_name']);
        return {'success': true, 'message': 'Login Berhasil'};
      } else {
        return {'success': false, 'message': data['message']};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error koneksi: $e'};
    }
  }

  // --- LOGOUT ---
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Hapus semua data sesi
  }

  // --- CEK STATUS LOGIN ---
  Future<bool> isLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_login') ?? false;
  }

  // --- AMBIL NAMA USER ---
  Future<String> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('full_name') ?? 'User';
  }
}
