import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewProductsScreen extends StatelessWidget {
  const ViewProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // Safety check
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("My Products")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('products')
            .where('vendorId', isEqualTo: user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          // 🔹 While loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 🔹 If error
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          // 🔹 If no data
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No products added yet."));
          }

          // 🔹 Display product list
          final products = snapshot.data!.docs;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  leading: p['imageUrl'] != null
                      ? Image.network(p['imageUrl'],
                          width: 50, height: 50, fit: BoxFit.cover)
                      : const Icon(Icons.image_rounded, size: 50, color: Colors.pink),
                  title: Text(p['name'] ?? 'Unnamed Product'),
                  subtitle: Text(
                    "₹${p['price'] ?? 0} - ${p['isApproved'] == true ? '✅ Approved' : '⏳ Pending'}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
