import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static final db = FirebaseFirestore.instance;

  static String get userId =>
      FirebaseAuth.instance.currentUser!.uid;

  // 🔥 REAL-TIME PORTFOLIO STREAM
  static Stream<List<Map<String, dynamic>>> portfolioStream() {
    return db
        .collection("users")
        .doc(userId)
        .snapshots()
        .map((doc) {
      if (!doc.exists) return [];

      List data = doc.data()?["portfolio"] ?? [];

      return data.map((e) => Map<String, dynamic>.from(e)).toList();
    });
  }

  // 🔥 SAVE PORTFOLIO
  static Future<void> savePortfolio(List holdings) async {
    await db.collection("users").doc(userId).set({
      "portfolio": holdings.map((h) => {
            "symbol": h.symbol,
            "quantity": h.quantity,
            "avgPrice": h.avgPrice,
          }).toList()
    });
  }
}