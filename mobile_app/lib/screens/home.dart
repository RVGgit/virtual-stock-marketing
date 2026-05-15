import 'package:flutter/material.dart';
import 'portfolio.dart';

class HomeScreen extends StatelessWidget {
  final List<String> stocks = ["AAPL", "TSLA", "GOOG"];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text("Stocks"),
  actions: [
    IconButton(
      icon: Icon(Icons.account_balance_wallet),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PortfolioScreen()),
        );
      },
    )
  ],
),
    );
  }
}