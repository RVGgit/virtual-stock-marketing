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