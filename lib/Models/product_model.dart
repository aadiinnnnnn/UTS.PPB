class Product {
  // Sesuaikan nama variabel dengan kolom di Database MySQL (apotek.sql)
  final String
      id; // product_id di database biasanya int, tapi JSON sering dibaca string
  final String name;
  final String imageUrl;
  final double price;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
  });

  // Factory untuk convert dari JSON (PHP) ke Dart Object
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['product_id'].toString(),
      name: json['name'],
      // Pastikan kolom image_url di database berisi 'assets/images/...'
      imageUrl: json['image_url'] ?? '',
      // Parsing aman untuk angka (decimal/int ke double)
      price: double.parse(json['price'].toString()),
      description: json['description'] ?? 'Tidak ada deskripsi',
    );
  }
}
