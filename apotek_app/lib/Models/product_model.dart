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
    imageUrl: 'assets/images/Untitled design (1).webp',
    price: 8500,
  ),
  Product(
    name: 'Vitamin C IPI',
    imageUrl: 'assets/images/3.webp',
    price: 12000,
  ),
  Product(
    name: 'Masker Medis Sensi',
    imageUrl: 'assets/images/4.webp',
    price: 25000,
  ),
  Product(
    name: 'Tolak Angin Cair',
    imageUrl: 'assets/images/tolakangin.webp',
    price: 18000,
  ),
  Product(
    name: 'Obat Batuk Woods',
    imageUrl: 'assets/images/8.webp',
    price: 22000,
  ),
  Product(
    name: 'Panadol Biru',
    imageUrl: 'assets/images/5.webp',
    price: 12000,
  ),
  Product(
    name: 'Counterpain',
    imageUrl: 'assets/images/7.webp',
    price: 35000,
  ),
];

// Data untuk rekomendasi obat
final List<Product> rekomendasiObat = [
  Product(
      name: 'Obat Batuk Woods', imageUrl: 'assets/images/8.webp', price: 22000),
  Product(name: 'Panadol Biru', imageUrl: 'assets/images/5.webp', price: 10000),
  Product(name: 'Counterpain', imageUrl: 'assets/images/7.webp', price: 35000),
];

// Data untuk vitamin
final List<Product> vitamin = [
  Product(
      name: 'Enervon-C', imageUrl: 'assets/images/enveronc.webp', price: 45000),
  Product(
      name: 'Imboost Force',
      imageUrl: 'assets/images/imboost.webp',
      price: 75000),
  Product(
      name: 'Redoxon', imageUrl: 'assets/images/redoxon.webp', price: 40000),
];

// Data untuk alat medis
final List<Product> alatMedis = [
  Product(
      name: 'Masker Medis Sensi',
      imageUrl: 'assets/images/4.webp',
      price: 25000),
  Product(
      name: 'Sarung Tangan Steril',
      imageUrl: 'assets/images/steril.webp',
      price: 50000),
  Product(name: 'Hansaplast', imageUrl: 'assets/images/6.webp', price: 7500),
];
