import 'dart:async';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../services/api_service.dart';
import '../utils/indicators.dart';

class CandleData {
  final DateTime time;
  final double open, high, low, close;

  CandleData(this.time, this.open, this.high, this.low, this.close);
}

class StockChartScreen extends StatefulWidget {
  final String symbol;

  const StockChartScreen({super.key, required this.symbol});

  @override
  State<StockChartScreen> createState() => _StockChartScreenState();
}

class _StockChartScreenState extends State<StockChartScreen> {
  List<CandleData> candles = [];

  List<double> closes = [];
  List<double> rsi = [];
  List<double> smaFast = [];
  List<double> smaSlow = [];

  Timer? timer;

  @override
  void initState() {
    super.initState();
    loadData();
    startLive();
  }

  void loadData() async {
    candles = await ApiService.fetchCandles(widget.symbol);

    closes = candles.map((e) => e.close).toList();

    rsi = calculateRSI(closes);
    smaFast = calculateSMA(closes, 5);
    smaSlow = calculateSMA(closes, 10);

    setState(() {});
  }

  void startLive() {
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      loadData();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.symbol),
        backgroundColor: Colors.black,
      ),
      body: candles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // 🔥 MAIN CANDLE CHART
                Expanded(
                  flex: 3,
                  child: SfCartesianChart(
                    backgroundColor: Colors.black,
                    primaryXAxis: DateTimeAxis(),
                    series: [
                      CandleSeries<CandleData, DateTime>(
                        dataSource: candles,
                        xValueMapper: (d, _) => d.time,
                        lowValueMapper: (d, _) => d.low,
                        highValueMapper: (d, _) => d.high,
                        openValueMapper: (d, _) => d.open,
                        closeValueMapper: (d, _) => d.close,
                        bullColor: Colors.green,
                        bearColor: Colors.red,
                      ),

                      // 🔵 SMA FAST
                      LineSeries<CandleData, DateTime>(
                        dataSource: candles,
                        xValueMapper: (d, i) => d.time,
                        yValueMapper: (d, i) =>
                            i < smaFast.length ? smaFast[i] : null,
                        color: Colors.blue,
                      ),

                      // 🟡 SMA SLOW
                      LineSeries<CandleData, DateTime>(
                        dataSource: candles,
                        xValueMapper: (d, i) => d.time,
                        yValueMapper: (d, i) =>
                            i < smaSlow.length ? smaSlow[i] : null,
                        color: Colors.yellow,
                      ),
                    ],
                  ),
                ),

                // 🔥 RSI CHART
                Expanded(
                  flex: 1,
                  child: SfCartesianChart(
                    backgroundColor: Colors.black,
                    primaryXAxis: NumericAxis(),
                    primaryYAxis: NumericAxis(minimum: 0, maximum: 100),
                    series: [
                      LineSeries<double, int>(
                        dataSource: rsi,
                        xValueMapper: (value, index) => index,
                        yValueMapper: (value, _) => value,
                        color: Colors.purple,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}