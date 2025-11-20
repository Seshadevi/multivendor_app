class ProductModel {
  final String id;
  final String vendorId;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final bool approved;

  ProductModel({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.approved,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'vendorId': vendorId,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'approved': approved,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductModel(
      id: docId,
      vendorId: map['vendorId'],
      name: map['name'],
      description: map['description'],
      price: (map['price'] ?? 0).toDouble(),
      imageUrl: map['imageUrl'] ?? '',
      approved: map['approved'] ?? false,
    );
  }
}
