import 'package:flutter/material.dart';
import 'package:user_app/screens/user/card_services.dart';
// import 'package:user_app/services/cart_service.dart';

class ProductDetailsPage extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final CartService cartService = CartService();

    return Scaffold(
      appBar: AppBar(
        title: Text('Product Details'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🖼 Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: product['imageUrl'] != null &&
                        product['imageUrl'].toString().isNotEmpty
                    ? Image.network(
                        product['imageUrl'],
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) =>
                            const Icon(Icons.broken_image, size: 80),
                      )
                    : const Icon(Icons.image, size: 100, color: Colors.grey),
              ),
              const SizedBox(height: 20),

              // 🏷 Product Name
              Text(
                product['name'] ?? 'No Name',
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              // 💰 Price
              Text(
                "₹${product['price'] ?? '--'}",
                style: const TextStyle(
                    fontSize: 20,
                    color: Colors.green,
                    fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              // 📜 Description
              Text(
                product['description'] ?? 'No description available.',
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),

              const SizedBox(height: 30),

              // 🛒 Add to Cart Button
              Center(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await cartService.addToCart(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Added to Cart Successfully!")),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text("Add to Cart"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 🛍 Buy Now Button
              Center(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Buy Now feature coming soon!"),
                      ),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text("Buy Now"),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    side: const BorderSide(color: Colors.pink),
                    foregroundColor: Colors.pink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
