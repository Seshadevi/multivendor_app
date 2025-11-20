import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ViewVendorsScreen extends StatefulWidget {
  const ViewVendorsScreen({super.key});

  @override
  State<ViewVendorsScreen> createState() => _ViewVendorsScreenState();
}

class _ViewVendorsScreenState extends State<ViewVendorsScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _loading = false;

  /// Add a new vendor (creates user + Firestore record)
  Future<void> _addVendorDialog() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Vendor"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Vendor Name"),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Vendor Email"),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Vendor Password"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _emailController.clear();
              _passwordController.clear();
              _nameController.clear();
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: _loading ? null : _createVendor,
            child: _loading
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Add"),
          ),
        ],
      ),
    );
  }

  /// Creates vendor account in FirebaseAuth + Firestore
  Future<void> 
  _createVendor() async {
    setState(() => _loading = true);
    try {
      final userCred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      await FirebaseFirestore.instance.collection('users').doc(userCred.user!.uid).set({
        'email': _emailController.text.trim(),
        'role': 'vendor',
        'name': _nameController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Vendor added successfully!")),
        );
        Navigator.pop(context); // close dialog
        _emailController.clear();
        _passwordController.clear();
        _nameController.clear();
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message ?? "Error adding vendor")));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vendors"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addVendorDialog,
        child: const Icon(Icons.add, color: Colors.pink),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .where('role', isEqualTo: 'vendor')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final vendors = snapshot.data!.docs;

          if (vendors.isEmpty) {
            return const Center(child: Text("No vendors found."));
          }

          return ListView.builder(
            itemCount: vendors.length,
            itemBuilder: (context, index) {
              final vendor = vendors[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.store, color: Colors.pink),
                  title: Text(vendor['email'] ?? 'No email'),
                  subtitle: Text("ID: ${vendors[index].id}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
