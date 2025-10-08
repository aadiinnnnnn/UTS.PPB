// lib/models/product_model.dart

class Product {
  final String name;
  final String imageUrl;
  final double price;
  final String description;

  Product({
    required this.name,
    required this.imageUrl,
    required this.price,
    this.description =
        'Deskripsi produk akan ditampilkan di sini. Ini adalah contoh deskripsi untuk produk kesehatan.',
  });
}

// Dummy data untuk produk populer
final List<Product> popularProducts = [
  Product(
    name: 'Paracetamol 500mg',
    imageUrl: 'https://via.placeholder.com/150/81C784/FFFFFF?Text=Obat',
    price: 8500,
  ),
  Product(
    name: 'Vitamin C IPI',
    imageUrl: 'https://via.placeholder.com/150/4DB6AC/FFFFFF?Text=Vitamin',
    price: 12000,
  ),
  Product(
    name: 'Masker Medis Sensi',
    imageUrl: 'https://via.placeholder.com/150/26A69A/FFFFFF?Text=Alkes',
    price: 25000,
  ),
  Product(
    name: 'Tolak Angin Cair',
    imageUrl: 'https://via.placeholder.com/150/00897B/FFFFFF?Text=Herbal',
    price: 18000,
  ),
];
