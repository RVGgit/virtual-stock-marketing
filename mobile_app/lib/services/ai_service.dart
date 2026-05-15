import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  final String baseUrl = "http://10.0.2.2:5000"; // change if real device

  Future<Map<String, dynamic>> getPrediction(double price) async {
    final response = await http.post(
      Uri.parse("$baseUrl/predict"),
      body: {"price": price.toString()},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load prediction");
    }
  }
}