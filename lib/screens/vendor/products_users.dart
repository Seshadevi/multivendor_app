// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class MyProductsPage extends StatelessWidget {
//   const MyProductsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final uid = FirebaseAuth.instance.currentUser!.uid;

//     return Scaffold(
//       appBar: AppBar(title: const Text('My Products')),
//       body: StreamBuilder(
//         stream: FirebaseFirestore.instance
//             .collection('products')
//             .where('vendorId', isEqualTo: uid)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text('No products yet.'));
//           }

//           final products = snapshot.data!.docs;

//           return ListView.builder(
//             itemCount: products.length,
//             itemBuilder: (context, i) {
//               final data = products[i].data();
//               return ListTile(
//                 title: Text(data['name']),
//                 subtitle: Text('Price: ₹${data['price']}'),
//                 trailing: Icon(
//                   data['approved'] ? Icons.check_circle : Icons.pending,
//                   color: data['approved'] ? Colors.green : Colors.orange,
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
