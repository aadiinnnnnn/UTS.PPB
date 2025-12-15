import 'package:flutter/material.dart';
import '../Models/product_model.dart';
import '../Services/product_service.dart';
import '../Widget/product_card.dart';

class AlatMedisScreen extends StatefulWidget {
  const AlatMedisScreen({super.key});

  @override
  State<AlatMedisScreen> createState() => _AlatMedisScreenState();
}

class _AlatMedisScreenState extends State<AlatMedisScreen> {
  final ProductService _productService = ProductService();
  late Future<List<Product>> _alatMedisFuture;

  @override
  void initState() {
    super.initState();
    _alatMedisFuture = _productService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alat Medis')),
      body: FutureBuilder<List<Product>>(
        future: _alatMedisFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data alat medis."));
          }

          // FILTER: Hanya ambil yang categoryId == '3'
          final alatMedisList = snapshot.data!
              .where((product) => product.categoryId == '3')
              .toList();

          if (alatMedisList.isEmpty) {
            return const Center(child: Text("Stok alat medis kosong."));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 0.75,
            ),
            itemCount: alatMedisList.length,
            itemBuilder: (context, index) {
              return ProductCard(product: alatMedisList[index]);
            },
          );
        },
      ),
    );
  }
}
