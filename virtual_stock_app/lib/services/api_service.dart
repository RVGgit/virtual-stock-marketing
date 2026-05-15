import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const apiKey = "5OIT9TOUWAAI0HWK";

  static Future<List<CandleData>> fetchCandles(String symbol) async {
  final url = Uri.parse("http://localhost:5000/candles/$symbol");

  final response = await http.get(url);
  final data = jsonDecode(response.body);

  return (data["candles"] as List).map((e) {
    return CandleData(
      DateTime.fromMillisecondsSinceEpoch(e["time"] * 1000),
      (e["open"] ?? 0).toDouble(),
      (e["high"] ?? 0).toDouble(),
      (e["low"] ?? 0).toDouble(),
      (e["close"] ?? 0).toDouble(),
    );
  }).toList();
}

  static Future<List<double>> fetchChartData(String symbol) async {
  final response =
      await http.get(Uri.parse("http://localhost:5000/chart/$symbol"));

  return List<double>.from(json.decode(response.body));
}
}