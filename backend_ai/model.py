import numpy as np

def monte_carlo(price, days=30, simulations=1000):
    results = []

    for _ in range(simulations):
        simulated_price = price

        for _ in range(days):
            daily_return = np.random.normal(0.001, 0.02)  # realistic drift
            simulated_price *= (1 + daily_return)

        results.append(simulated_price)

    results = np.array(results)

    return {
        "expected_price": float(np.mean(results)),
        "min_price": float(np.min(results)),
        "max_price": float(np.max(results)),
        "risk": float(np.std(results)),
        "confidence_up": float(np.mean(results > price))
    }