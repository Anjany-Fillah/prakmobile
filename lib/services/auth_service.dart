import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
static const String BASE_URL = "http://10.0.2.2/CodeIgniter-3.1-stable/index.php/auth";


  Future<http.Response> register(String username, String email, String password) {
    final uri = Uri.parse('$BASE_URL/register');
    return http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({'username': username, 'email': email, 'password': password}),
    );
  }

  Future<http.Response> login(String username, String password) {
    final uri = Uri.parse('$BASE_URL/login');
    return http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({'username': username, 'password': password}),
    );
  }
}
