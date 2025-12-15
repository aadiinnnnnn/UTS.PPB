import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../Models/product_model.dart';
import '../Screen/edit_product_screen.dart';
import '../Services/product_service.dart';
import '../Services/cart_service.dart'; // Tambahkan import ini

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Format Mata Uang Rupiah
    final formatCurrency =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- 1. GAMBAR PRODUK ---
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                product.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) => const Center(
                  child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
            ),
          ),

          // --- 2. INFORMASI PRODUK ---
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  formatCurrency.format(product.price),
                  style: TextStyle(
                      color: Colors.green[700], fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // --- 3. TOMBOL AKSI (Cart, Edit, Delete) ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // A. Tombol Tambah ke Keranjang (Hijau)
                IconButton(
                  icon: const Icon(Icons.shopping_cart_checkout,
                      color: Colors.green),
                  tooltip: "Beli",
                  onPressed: () async {
                    // Panggil Service Keranjang
                    CartService cartService = CartService();
                    bool success = await cartService.addToCart(product.id);

                    if (!context.mounted) return;

                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('${product.name} masuk keranjang!')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Gagal (Pastikan sudah Login)')),
                      );
                    }
                  },
                ),

                // Bagian Admin (Edit & Hapus)
                Row(
                  children: [
                    // B. Tombol Edit (Biru)
                    IconButton(
                      icon:
                          const Icon(Icons.edit, color: Colors.blue, size: 20),
                      tooltip: "Edit",
                      onPressed: () async {
                        bool? result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  EditProductScreen(product: product)),
                        );

                        if (result == true && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    'Data berhasil diubah, tarik layar untuk refresh')),
                          );
                        }
                      },
                    ),

                    // C. Tombol Hapus (Merah)
                    IconButton(
                      icon:
                          const Icon(Icons.delete, color: Colors.red, size: 20),
                      tooltip: "Hapus",
                      onPressed: () {
                        _showDeleteDialog(context);
                      },
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // Dialog Konfirmasi Hapus
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Produk?"),
        content: Text("Yakin ingin menghapus ${product.name}?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(ctx); // Tutup dialog

              ProductService service = ProductService();
              bool success = await service.deleteProduct(product.id);

              if (success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content:
                          Text("Berhasil dihapus. Tarik layar untuk refresh.")),
                );
              }
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
