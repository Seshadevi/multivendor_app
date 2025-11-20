import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _name = TextEditingController();
  final _desc = TextEditingController();
  final _price = TextEditingController();
  bool _loading = false;

  Future<void> _uploadProduct() async {
    if (_name.text.isEmpty || _price.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() => _loading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) throw Exception("User not logged in");

      // Fetch vendor details
      final vendorDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final vendorData = vendorDoc.data() ?? {};

      final vendorName = vendorData['name'] ?? "Unknown Vendor";
      final vendorEmail = vendorData['email'] ?? "No Email";

      // Upload product
      await FirebaseFirestore.instance.collection('products').add({
        'name': _name.text.trim(),
        'description': _desc.text.trim(),
        'price': double.parse(_price.text),

        // Vendor details
        'vendorId': user.uid,
        'vendorName': vendorName,
        'vendorEmail': vendorEmail,

        // Dummy Image
        'imageUrl': 'https://via.placeholder.com/150',

        'isApproved': false,
        'createdAt': Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Product added! Awaiting admin approval.")),
      );

      _name.clear();
      _desc.clear();
      _price.clear();

    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Product Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _desc,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _price,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _uploadProduct,
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Add Product",
                      style: TextStyle(color: Colors.pink),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
