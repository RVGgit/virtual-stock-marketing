import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  Future<Map<String, dynamic>> fetchPortfolio() async {
    final res =
        await http.get(Uri.parse("http://localhost:5000/portfolio"));

    return json.decode(res.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("💼 Portfolio")),
      body: FutureBuilder(
        future: fetchPortfolio(),
        builder: (context, snapshot) {

          // 🔄 Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ Error
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          // ❌ No Data
          if (!snapshot.hasData) {
            return const Center(child: Text("No data"));
          }

          final data = snapshot.data as Map<String, dynamic>;
          final balance = data["balance"];
          final portfolio = data["portfolio"] as List;

          return Column(
            children: [

              // 💰 BALANCE
              Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      Text("Balance: \$${data["balance"]}",
          style: const TextStyle(fontSize: 18)),

      const SizedBox(height: 8),

      Text("Invested: \$${totalInvested.toString()}"),

      Text("Current: \$${totalCurrent.toString()}"),

      const SizedBox(height: 8),

      Text(
        "Total P/L: \$${totalPnl.toString()}",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isProfit ? Colors.green : Colors.red,
        ),
      ),
    ],
  ),
),,

              const Divider(),

              // 📊 TRADES LIST
              Expanded(
  child: ListView.builder(
    itemCount: portfolio.length,
    itemBuilder: (context, index) {
      final p = portfolio[index];

      final isProfit = p["pnl"] >= 0;

      return Card(
        child: ListTile(
          title: Text(p["symbol"]),
          subtitle: Text(
            "Qty: ${p["qty"]} | Avg: \$${p["avg_price"]}",
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("₹${p["current_price"]}"),
              Text(
                "P/L: ${p["pnl"]}",
                style: TextStyle(
                  color: isProfit ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
),
            ],
          );
        },
      ),
    );
  }
}