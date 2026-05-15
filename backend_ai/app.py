from flask import Flask, jsonify
import requests
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

@app.route("/price/<symbol>")
def price(symbol):

    url = f"https://query1.finance.yahoo.com/v8/finance/chart/{symbol}"
    res = requests.get(url).json()

    price = res["chart"]["result"][0]["meta"]["regularMarketPrice"]

    return {"price": price}

if __name__ == "__main__":
    app.run(debug=True)