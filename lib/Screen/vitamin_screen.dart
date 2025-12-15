import 'package:flutter/material.dart';
import '../Models/product_model.dart';
import '../Services/product_service.dart';
import '../Widget/product_card.dart';

class VitaminScreen extends StatefulWidget {
  const VitaminScreen({super.key});

  @override
  State<VitaminScreen> createState() => _VitaminScreenState();
}

class _VitaminScreenState extends State<VitaminScreen> {
  final ProductService _productService = ProductService();
  late Future<List<Product>> _vitaminFuture;

  @override
  void initState() {
    super.initState();
    _vitaminFuture = _productService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vitamin')),
      body: FutureBuilder<List<Product>>(
        future: _vitaminFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data vitamin."));
          }

          // FILTER: Hanya ambil yang categoryId == '2' (Sesuai Database Anda)
          final vitaminList = snapshot.data!
              .where((product) => product.categoryId == '2')
              .toList();

          if (vitaminList.isEmpty) {
            return const Center(child: Text("Stok vitamin kosong."));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 0.75,
            ),
            itemCount: vitaminList.length,
            itemBuilder: (context, index) {
              return ProductCard(product: vitaminList[index]);
            },
          );
        },
      ),
    );
  }
}
