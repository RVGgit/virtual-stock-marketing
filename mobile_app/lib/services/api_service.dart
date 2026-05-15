import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<double> fetchPrice(String symbol) async {
  final url = Uri.parse("http://127.0.0.1:5000/price/$symbol");

  final res = await http.get(url);
  final data = jsonDecode(res.body);

  return (data["price"] ?? 0).toDouble();
}
}