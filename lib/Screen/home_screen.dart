import 'package:flutter/material.dart';
import '../Models/product_model.dart';
import '../Services/product_service.dart';
import '../Widget/product_card.dart';
import 'add_product_screen.dart'; // Pastikan file ini sudah dibuat sesuai panduan sebelumnya

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Instance service untuk komunikasi dengan API
  final ProductService _productService = ProductService();

  // Variabel future untuk menampung data produk
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    // Memuat data saat aplikasi pertama kali dibuka
    _productsFuture = _productService.getProducts();
  }

  // Fungsi untuk merefresh data (dipanggil setelah tambah data atau pull-to-refresh)
  Future<void> _refreshData() async {
    setState(() {
      _productsFuture = _productService.getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Apotek Sehat",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),

      // Tombol Tambah Produk (+)
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigasi ke halaman tambah produk
          // 'result' akan bernilai true jika user berhasil menyimpan data
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProductScreen()),
          );

          // Jika berhasil tambah data, refresh halaman Home
          if (result == true) {
            _refreshData();
          }
        },
        child: const Icon(Icons.add),
      ),

      // Body halaman menggunakan FutureBuilder untuk menangani data async
      body: RefreshIndicator(
        onRefresh: _refreshData, // Fitur tarik ke bawah untuk refresh
        child: FutureBuilder<List<Product>>(
          future: _productsFuture,
          builder: (context, snapshot) {
            // 1. Kondisi Loading (Sedang mengambil data)
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // 2. Kondisi Error (Gagal koneksi atau error API)
            else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        color: Colors.red, size: 60),
                    const SizedBox(height: 16),
                    Text(
                      "Gagal memuat data.\nPastikan XAMPP & Internet aktif.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    Text("Error: ${snapshot.error}",
                        style:
                            const TextStyle(fontSize: 10, color: Colors.grey)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshData,
                      child: const Text("Coba Lagi"),
                    ),
                  ],
                ),
              );
            }

            // 3. Kondisi Data Kosong
            else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text("Belum ada obat tersedia."),
              );
            }

            // 4. Kondisi Berhasil (Menampilkan Data)
            else {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Menampilkan 2 kolom
                  childAspectRatio: 0.7, // Mengatur rasio tinggi kartu
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final product = snapshot.data![index];
                  return ProductCard(product: product);
                },
              );
            }
          },
        ),
      ),
    );
  }
}
