import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:user_app/screens/user/produts_details.dart';
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String selectedCategory = "All";
  String searchQuery = "";

  List<String> categories = [
    "All",
    "Electronics",
    "Clothes",
    "Shoes",
    "Home",
    "Other"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),

      body: Column(
        children: [
          // 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(9.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: "Search products...",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() => searchQuery = value.trim());
              },
            ),
          ),

          // 🔽 CATEGORY DROPDOWN
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 12),
          //   child: DropdownButtonFormField(
          //     value: selectedCategory,
          //     decoration: const InputDecoration(
          //       labelText: "Filter by Category",
          //       border: OutlineInputBorder(),
          //     ),
          //     items: categories
          //         .map((c) => DropdownMenuItem(value: c, child: Text(c)))
          //         .toList(),
          //     onChanged: (value) {
          //       setState(() => selectedCategory = value.toString());
          //     },
          //   ),
          // ),

          // const SizedBox(height: 10),

          // 🔽 PRODUCT LIST
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('products')
                  .where('isApproved', isEqualTo: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                var products = snapshot.data!.docs;

                // 🔍 Filter by Search
                if (searchQuery.isNotEmpty) {
                  products = products.where((doc) {
                    final p = doc.data() as Map<String, dynamic>;
                    return p['name']
                        .toString()
                        .toLowerCase()
                        .contains(searchQuery.toLowerCase());
                  }).toList();
                }

                // 🔽 Filter by Category
                if (selectedCategory != "All") {
                  products = products.where((doc) {
                    final p = doc.data() as Map<String, dynamic>;
                    return p['category'] == selectedCategory;
                  }).toList();
                }

                if (products.isEmpty) {
                  return const Center(child: Text("No products found"));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final p = products[index].data()
                        as Map<String, dynamic>;

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailsPage(product: p),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: p['imageUrl'] != null
                                  ? Image.network(p['imageUrl'],
                                      width: double.infinity,
                                      fit: BoxFit.cover)
                                  : const Icon(Icons.image, size: 60,color: Colors.pink,),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['name'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text("₹${p['price']}"),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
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
