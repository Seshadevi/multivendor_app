// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/product_model.dart';

// class FirestoreService {
//   final _db = FirebaseFirestore.instance;

//   Future<void> addProduct(ProductModel product) async {
//     await _db.collection('products').add(product.toMap());
//   }

//   Stream<List<ProductModel>> getPendingProducts() {
//     return _db
//         .collection('products')
//         .where('status', isEqualTo: 'pending')
//         .snapshots()
//         .map((snap) =>
//             snap.docs.map((d) => ProductModel.fromMap(d.data(), d.id)).toList());
//   }

//   Stream<List<ProductModel>> getApprovedProducts() {
//     return _db
//         .collection('products')
//         .where('status', isEqualTo: 'approved')
//         .snapshots()
//         .map((snap) =>
//             snap.docs.map((d) => ProductModel.fromMap(d.data(), d.id)).toList());
//   }

//   Future<void> approveProduct(String productId) async {
//     await _db.collection('products').doc(productId).update({'status': 'approved'});
//   }
// }
