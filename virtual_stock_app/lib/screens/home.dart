import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'stock_chart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> stocks = const ["AAPL", "TSLA"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("📊 Live Stocks")),
      body: ListView.builder(
        itemCount: stocks.length,
        itemBuilder: (context, index) {
          return FutureBuilder(
            future: ApiService.fetchStock(stocks[index]),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const ListTile(title: Text("Loading..."));
              }

              final data = snapshot.data as Map<String, dynamic>;

              final price = data["05. price"] ?? "0";
              final change = data["10. change percent"] ?? "0%";
              final totalInvested = data["total_invested"] ?? 0;
              final totalCurrent = data["total_current"] ?? 0;
              final totalPnl = data["total_pnl"] ?? 0;
              final isProfit = totalPnl >= 0;

              return ListTile(
                title: Text(stocks[index]),
                subtitle: Text("Price: $price"),
                trailing: Text(change),
                onTap: () {
                  Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => StockChartScreen(symbol: stocks[index]),
  ),
);
                },
              );
            },
          );
        },
      ),
    );
  }
}