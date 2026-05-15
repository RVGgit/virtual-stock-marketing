import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Portfolio")),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: FirebaseService.portfolioStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final holdings = snapshot.data!;

          if (holdings.isEmpty) {
            return Center(child: Text("No Holdings"));
          }

          return ListView.builder(
            itemCount: holdings.length,
            itemBuilder: (context, index) {
              final h = holdings[index];

              return Card(
                child: ListTile(
                  title: Text(h["symbol"]),
                  subtitle: Text(
                      "Qty: ${h["quantity"]} | Avg: ₹${h["avgPrice"]}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}