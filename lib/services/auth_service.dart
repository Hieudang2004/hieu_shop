import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<String?> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username.trim(),
          'password': password.trim(),
          'expiresInMins': 30, // chỉ định thời gian hết hạn token
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['accessToken'] ?? data['token']; // DummyJSON đôi khi dùng accessToken
      } else {
        // Nếu sai user/pass, DummyJSON trả về code 400 và message lỗi
        return null;
      }
    } catch (e) {
      print('Lỗi kết nối mạng: $e');
      return null;
    }
  }
}