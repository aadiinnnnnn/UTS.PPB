class Product {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String description;
  final String categoryId; // 1=Obat, 2=Vitamin, 3=Alat Medis
  final bool isPopular; // true/false

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.categoryId,
    required this.isPopular,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['product_id']?.toString() ?? '0',
      name: json['name'] ?? '',
      imageUrl: json['image_url'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      description: json['description'] ?? '-',
      categoryId: json['category_id']?.toString() ?? '1',
      // Anggap populer jika is_popular bernilai 1
      isPopular: (json['is_popular'].toString() == '1'),
    );
  }
}
