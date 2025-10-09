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

// Data untuk rekomendasi obat
final List<Product> rekomendasiObat = [
  Product(
      name: 'Obat Batuk Woods',
      imageUrl: 'https://via.placeholder.com/150/80DEEA/FFFFFF?Text=Obat',
      price: 22000),
  Product(
      name: 'Panadol',
      imageUrl: 'https://via.placeholder.com/150/80DEEA/FFFFFF?Text=Obat',
      price: 10000),
  Product(
      name: 'Counterpain',
      imageUrl: 'https://via.placeholder.com/150/80DEEA/FFFFFF?Text=Obat',
      price: 35000),
];

// Data untuk vitamin
final List<Product> vitamin = [
  Product(
      name: 'Enervon-C',
      imageUrl: 'https://via.placeholder.com/150/4DD0E1/FFFFFF?Text=Vitamin',
      price: 45000),
  Product(
      name: 'Imboost Force',
      imageUrl: 'https://via.placeholder.com/150/0097A7/FFFFFF?Text=Vitamin',
      price: 75000),
  Product(
      name: 'Redoxon',
      imageUrl: 'https://via.placeholder.com/150/4DD0E1/FFFFFF?Text=Vitamin',
      price: 40000),
];

// Data untuk alat medis
final List<Product> alatMedis = [
  Product(
      name: 'Masker Medis Sensi',
      imageUrl: 'https://via.placeholder.com/150/26A69A/FFFFFF?Text=Alkes',
      price: 25000),
  Product(
      name: 'Sarung Tangan Steril',
      imageUrl: 'https://via.placeholder.com/150/26C6DA/FFFFFF?Text=Alkes',
      price: 50000),
  Product(
      name: 'Hansaplast',
      imageUrl: 'https://via.placeholder.com/150/26C6DA/FFFFFF?Text=Alkes',
      price: 7500),
];
