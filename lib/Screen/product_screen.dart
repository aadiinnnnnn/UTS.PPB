import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widget/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Menambahkan lebih banyak produk untuk mengisi halaman
    final List<Product> allProducts = [
      ...popularProducts,
      Product(
        name: 'Enervon-C',
        imageUrl: 'assets/images/enveronc.webp',
        price: 45000,
      ),
      Product(
        name: 'Hansaplast',
        imageUrl: 'assets/images/6.webp',
        price: 7500,
      ),
      Product(
        name: 'Madu TJ',
        imageUrl: 'assets/images/madu.webp',
        price: 28000,
      ),
      Product(
        name: 'Betadine',
        imageUrl: 'assets/images/betadine.webp',
        price: 15000,
      ),
      Product(
        name: 'Imboost Force',
        imageUrl: 'assets/images/imboost.webp',
        price: 75000,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk & Kategori'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Fungsi pencarian bisa ditambahkan di sini
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 produk per baris
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.75, // Menyesuaikan rasio kartu produk
        ),
        itemCount: allProducts.length,
        itemBuilder: (context, index) {
          return ProductCard(product: allProducts[index]);
        },
      ),
    );
  }
}
