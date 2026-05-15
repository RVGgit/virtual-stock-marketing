import '../models/holding.dart';
import 'firebase_service.dart';

class PortfolioService {
  static List<Holding> holdings = [];

  // 🔥 BUY
  static void buy(String symbol, int qty, double price) {
    final existing = holdings.where((h) => h.symbol == symbol).toList();

    if (existing.isNotEmpty) {
      final h = existing.first;

      double totalCost = (h.avgPrice * h.quantity) + (price * qty);
      h.quantity += qty;
      h.avgPrice = totalCost / h.quantity;
    } else {
      holdings.add(Holding(
        symbol: symbol,
        quantity: qty,
        avgPrice: price,
      ));
    }

    // ✅ SAVE TO FIREBASE
    FirebaseService.savePortfolio(holdings);
  }

  // 🔥 SELL
  static void sell(String symbol, int qty) {
    final existing = holdings.where((h) => h.symbol == symbol).toList();

    if (existing.isEmpty) return;

    final h = existing.first;

    h.quantity -= qty;

    if (h.quantity <= 0) {
      holdings.remove(h);
    }

    // ✅ SAVE TO FIREBASE
    FirebaseService.savePortfolio(holdings);
  }
}