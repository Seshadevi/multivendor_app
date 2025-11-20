import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ViewProductsScreen extends StatefulWidget {
  const ViewProductsScreen({super.key});

  @override
  State<ViewProductsScreen> createState() => _ViewProductsScreenState();
}

class _ViewProductsScreenState extends State<ViewProductsScreen> {
  String selectedFilter = "all"; // all, approved, pending

  Future<void> _updateApproval(String id, bool status) async {
    await FirebaseFirestore.instance.collection('products').doc(id).update({
      'isApproved': status,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Products")),
      body: Column(
        children: [
          // 🔥 FILTER DROPDOWN
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField(
              value: selectedFilter,
              decoration: const InputDecoration(
                labelText: "Filter Products",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "all", child: Text("All")),
                DropdownMenuItem(value: "approved", child: Text("Approved")),
                DropdownMenuItem(value: "pending", child: Text("Pending")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedFilter = value!;
                });
              },
            ),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('products').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No products found"));
                }

                // 🟩 FILTER LOGIC
                final products = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final isApproved = data['isApproved'] ?? false;

                  if (selectedFilter == "approved") return isApproved;
                  if (selectedFilter == "pending") return !isApproved;
                  return true; // all
                }).toList();

                return ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final data =
                        products[index].data() as Map<String, dynamic>? ?? {};
                    final docId = products[index].id;

                    final name = data['name'] ?? 'No Name';
                    final price = data['price'] ?? 0;
                    final imageUrl = data['imageUrl'] ??
                        'https://via.placeholder.com/150';
                    final isApproved = data['isApproved'] ?? false;

                    // 🔥 Vendor data
                    final vendorId = data['vendorId'] ?? 'Unknown Vendor';

                    return FutureBuilder<DocumentSnapshot>(
                      future: FirebaseFirestore.instance
                          .collection('users')
                          .doc(vendorId)
                          .get(),
                      builder: (context, vendorSnapshot) {
                        if (!vendorSnapshot.hasData) {
                          return const SizedBox();
                        }

                        final vendorData =
                            vendorSnapshot.data!.data() as Map<String, dynamic>?;

                        final vendorName =
                            vendorData?['name'] ?? 'Vendor Name';
                        final vendorEmail =
                            vendorData?['email'] ?? 'Email not found';

                        return Card(
                          margin: const EdgeInsets.all(8),
                          child: ListTile(
                            leading: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image_rounded,
                                  color: Colors.pink,
                                  size: 50,
                                );
                              },
                            ),
                            title: Text(name),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("₹$price • ${isApproved ? 'Approved' : 'Pending'}"),
                                const SizedBox(height: 4),
                                Text("Vendor: $vendorName"),
                                Text("Email: $vendorEmail"),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (!isApproved)
                                  IconButton(
                                    icon: const Icon(Icons.check, color: Colors.green),
                                    onPressed: () => _updateApproval(docId, true),
                                  ),
                                if (isApproved)
                                  IconButton(
                                    icon: const Icon(Icons.cancel, color: Colors.red),
                                    onPressed: () => _updateApproval(docId, false),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
