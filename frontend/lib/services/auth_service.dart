import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static const baseUrl = "http://localhost:5000/api/users";
  final storage = const FlutterSecureStorage();

  // Sign Up
  Future<bool> signUp(String username, String password) async {
    final url = Uri.parse('$baseUrl/signup');
    final res = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}));

    if (res.statusCode == 201) {
      final data = jsonDecode(res.body);
      await storage.write(key: 'jwt', value: data['token']);
      return true;
    }
    return false;
  }

  // Sign In
  Future<bool> signIn(String username, String password) async {
    final url = Uri.parse('$baseUrl/signin');
    final res = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      await storage.write(key: 'jwt', value: data['token']);
      return true;
    }
    return false;
  }

  // Get JWT
  Future<String?> getToken() async {
    return await storage.read(key: 'jwt');
  }

  Future<void> logout() async {
    await storage.delete(key: 'jwt');
  }
}
