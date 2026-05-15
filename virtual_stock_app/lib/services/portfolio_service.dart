
class Trade {
  final String symbol;
  final double price;
  final int quantity;
  final bool isBuy;

  Trade({
    required this.symbol,
    required this.price,
    required this.quantity,
    required this.isBuy,
  });
}

class PortfolioService {
  static double balance = 10000;
  static List<Trade> trades = [];

  static void buy(String symbol, double price, int qty) {
    double cost = price * qty;

    if (balance >= cost) {
      balance -= cost;
      trades.add(
        Trade(
          symbol: symbol,
          price: price,
          quantity: qty,
          isBuy: true,
        ),
      );
    }
  }

  static void sell(String symbol, double price, int qty) {
    balance += price * qty;

    trades.add(
      Trade(
        symbol: symbol,
        price: price,
        quantity: qty,
        isBuy: false,
      ),
    );
  }
}