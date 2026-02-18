import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // 1. Base URL - The address of your backend
  // CHANGE THIS to your actual InfinityFree domain!
  static const String baseUrl = "http://unistay.infinityfreeapp.com";
  // Note: If your files are directly in htdocs, you might not need "/htdocs" in the URL,
  // just "http://yourdomain.com/register.php". Try both if one fails.

  // 2. Register User Function
  static Future<Map<String, dynamic>> registerUser(
      String name, String email, String password) async {

    final Uri url = Uri.parse("$baseUrl/register.php");

    try {
      final response = await http.post(
        url,
        body: {
          "full_name": name,
          "email": email,
          "password": password,
        },
      );

      // 3. Decode the JSON response from PHP
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        return {"status": "error", "message": "Server error: ${response.statusCode}"};
      }
    } catch (e) {
      return {"status": "error", "message": "Connection failed: $e"};
    }
  }
}