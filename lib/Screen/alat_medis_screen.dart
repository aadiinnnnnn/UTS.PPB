import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widget/product_card.dart';

class AlatMedisScreen extends StatelessWidget {
  const AlatMedisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alat Medis'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.75,
        ),
        itemCount: alatMedis.length,
        itemBuilder: (context, index) {
          return ProductCard(product: alatMedis[index]);
        },
      ),
    );
  }
}
