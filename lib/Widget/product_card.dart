import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../Models/product_model.dart';
import '../Screen/edit_product_screen.dart'; // Import layar Edit
import '../Services/product_service.dart';
import '../Screen/home_screen.dart'; // Import Home untuk akses refresh (opsional, tapi lebih baik pakai callback)

class ProductCard extends StatelessWidget {
  final Product product;

  // Tambahkan callback ini agar Home Screen tau kalau ada data dihapus/diedit
  // (Anda mungkin perlu update HomeScreen sedikit nanti jika ingin auto-refresh sempurna)
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final formatCurrency =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Card(
      // Menggunakan Card agar lebih rapi
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- GAMBAR PRODUK ---
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                product.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) =>
                    const Center(child: Icon(Icons.broken_image)),
              ),
            ),
          ),

          // --- TEXT INFO ---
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
                Text(
                  formatCurrency.format(product.price),
                  style: TextStyle(
                      color: Colors.green[700], fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // --- TOMBOL EDIT & HAPUS ---
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Tombol Edit
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                onPressed: () async {
                  // Pindah ke layar Edit
                  bool? result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            EditProductScreen(product: product)),
                  );
                  // Jika berhasil edit, refresh halaman (perlu trigger ke parent)
                  if (result == true) {
                    // Cara cepat refresh: suruh user tarik layar (pull to refresh)
                    // Atau gunakan state management (Next Level)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Tarik layar ke bawah untuk melihat perubahan')),
                    );
                  }
                },
              ),
              // Tombol Hapus
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                onPressed: () {
                  _showDeleteDialog(context);
                },
              ),
            ],
          )
        ],
      ),
    );
  }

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
              Navigator.pop(ctx); // Tutup dialog dulu

              ProductService service = ProductService();
              bool success = await service.deleteProduct(product.id);

              if (success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Berhasil dihapus")));
                // Beri tahu user untuk refresh
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content:
                          Text('Tarik layar ke bawah untuk merefresh data')),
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
