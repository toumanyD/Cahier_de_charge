import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "http://10.0.2.2:5000/api";
  // 10.0.2.2 = localhost pour Android Emulator

  static Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": token,
    };
  }

  static Future<http.Response> post(String endpoint, Map data) async {
    final headers = await _headers();
    return http.post(
      Uri.parse("$baseUrl/$endpoint"),
      headers: headers,
      body: jsonEncode(data),
    );
  }

  static Future<http.Response> get(String endpoint) async {
    final headers = await _headers();
    return http.get(
      Uri.parse("$baseUrl/$endpoint"),
      headers: headers,
    );
  }
}
