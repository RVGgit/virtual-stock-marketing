import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/candle_data.dart';

class ApiService {

  // Fetch candlestick chart data
  static Future<List<CandleData>> fetchCandles(String symbol) async {
    final url = Uri.parse("http://127.0.0.1:5000/candles/$symbol");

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

  // Fetch live stock price
  static Future<double> fetchPrice(String symbol) async {
    final url = Uri.parse("http://127.0.0.1:5000/price/$symbol");

    final response = await http.get(url);
    final data = jsonDecode(response.body);

    return (data["price"] ?? 0).toDouble();
  }
}