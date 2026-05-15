List<double> calculateRSI(List<double> closes, {int period = 14}) {
  List<double> rsi = [];
  if (closes.length < period) return [];

  double gain = 0, loss = 0;

  for (int i = 1; i <= period; i++) {
    double change = closes[i] - closes[i - 1];
    if (change > 0) {
      gain += change;
    } else {
      loss -= change;
    }
  }

  gain /= period;
  loss /= period;

  rsi.add(100 - (100 / (1 + gain / loss)));

  for (int i = period + 1; i < closes.length; i++) {
    double change = closes[i] - closes[i - 1];
    double currentGain = change > 0 ? change : 0;
    double currentLoss = change < 0 ? -change : 0;

    gain = ((gain * (period - 1)) + currentGain) / period;
    loss = ((loss * (period - 1)) + currentLoss) / period;

    rsi.add(100 - (100 / (1 + gain / loss)));
  }

  return rsi;
}

List<double> calculateSMA(List<double> data, int period) {
  List<double> sma = [];
  for (int i = 0; i < data.length; i++) {
    if (i < period - 1) {
      sma.add(0);
    } else {
      double sum = 0;
      for (int j = i - period + 1; j <= i; j++) {
        sum += data[j];
      }
      sma.add(sum / period);
    }
  }
  return sma;
}