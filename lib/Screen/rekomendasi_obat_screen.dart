import 'package:flutter/material.dart';
import '../Models/product_model.dart';
import '../Services/product_service.dart';
import '../Widget/product_card.dart';

class RekomendasiObatScreen extends StatefulWidget {
  const RekomendasiObatScreen({super.key});

  @override
  State<RekomendasiObatScreen> createState() => _RekomendasiObatScreenState();
}

class _RekomendasiObatScreenState extends State<RekomendasiObatScreen> {
  final ProductService _productService = ProductService();
  late Future<List<Product>> _obatFuture;

  @override
  void initState() {
    super.initState();
    _obatFuture = _productService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rekomendasi Obat')),
      body: FutureBuilder<List<Product>>(
        future: _obatFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data obat."));
          }

          // FILTER: Hanya ambil yang categoryId == '1' (Obat)
          final obatList = snapshot.data!
              .where((product) => product.categoryId == '1')
              .toList();

          if (obatList.isEmpty) {
            return const Center(child: Text("Stok obat kosong."));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 0.75,
            ),
            itemCount: obatList.length,
            itemBuilder: (context, index) {
              return ProductCard(product: obatList[index]);
            },
          );
        },
      ),
    );
  }
}
