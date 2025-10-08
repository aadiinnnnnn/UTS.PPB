// lib/screens/products_screen.dart

import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk & Kategori')),
      body: const Center(child: Text('Halaman Daftar Produk')),
    );
  }
}
