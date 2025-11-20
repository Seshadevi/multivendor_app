// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';

// class ProductApprovalPage extends StatelessWidget {
//   const ProductApprovalPage({super.key});

//   Future<void> approveProduct(String id) async {
//     await FirebaseFirestore.instance
//         .collection('products')
//         .doc(id)
//         .update({'approved': true});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Product Approvals')),
//       body: StreamBuilder(
//         stream: FirebaseFirestore.instance
//             .collection('products')
//             .where('approved', isEqualTo: false)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text('No pending approvals.'));
//           }

//           final products = snapshot.data!.docs;

//           return ListView.builder(
//             itemCount: products.length,
//             itemBuilder: (context, i) {
//               final data = products[i].data();
//               return ListTile(
//                 title: Text(data['name']),
//                 subtitle: Text(data['description']),
//                 trailing: ElevatedButton(
//                   onPressed: () => approveProduct(products[i].id),
//                   child: const Text('Approve'),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
