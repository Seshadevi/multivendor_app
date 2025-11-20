import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> addToCart(Map<String, dynamic> product) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final cartItemRef = _db
        .collection("carts")
        .doc(user.uid)
        .collection("items")
        .doc(product['id']); // product ID

    final existing = await cartItemRef.get();

    if (existing.exists) {
      await cartItemRef.update({
        "quantity": FieldValue.increment(1),
      });
    } else {
      await cartItemRef.set({
        "id": product['id'],
        "name": product['name'],
        "price": product['price'],
        "imageUrl": product['imageUrl'],
        "quantity": 1,
        "createdAt": FieldValue.serverTimestamp(),
      });
    }
  }
}
