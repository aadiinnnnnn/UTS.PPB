import 'package:flutter/material.dart';
import '../Models/product_model.dart';
import '../Services/product_service.dart';
import '../Widget/product_card.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductService _productService = ProductService();
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = _productService.getProducts();
  }

  Future<void> _refreshData() async {
    setState(() {
      _productsFuture = _productService.getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey[100], // Warna background sedikit abu agar kartu menonjol
      appBar: AppBar(
        title: const Text(
          "Apotek Sehat",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 0,
      ),

      // Tombol Tambah Produk (Floating Button)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProductScreen()),
          );
          if (result == true) _refreshData();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: FutureBuilder<List<Product>>(
          future: _productsFuture,
          builder: (context, snapshot) {
            // 1. Loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            // 2. Error
            else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            // 3. Data Kosong
            else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Belum ada data obat."));
            }

            // 4. Sukses -> Kita bagi datanya disini
            final allProducts = snapshot.data!;

            // FILTER DATA (Pastikan categoryId sesuai dengan di Database Anda)
            // Kategori 1 = Obat, 2 = Vitamin, 3 = Alat Medis
            final popularProducts =
                allProducts.where((p) => p.isPopular).toList();
            final vitaminProducts =
                allProducts.where((p) => p.categoryId == '2').toList();
            final alatMedisProducts =
                allProducts.where((p) => p.categoryId == '3').toList();
            final otherProducts = allProducts
                .where((p) => p.categoryId == '1')
                .toList(); // Obat Biasa

            return SingleChildScrollView(
              padding: const EdgeInsets.only(
                  bottom: 80), // Biar tidak tertutup tombol
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- HEADER / BANNER ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Selamat Datang 👋",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Cari Kebutuhan Sehatmu?",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- SECTION 1: OBAT POPULER ---
                  if (popularProducts.isNotEmpty) ...[
                    _buildSectionTitle("🔥 Paling Populer"),
                    _buildHorizontalList(popularProducts),
                  ],

                  // --- SECTION 2: VITAMIN ---
                  if (vitaminProducts.isNotEmpty) ...[
                    _buildSectionTitle("💊 Vitamin & Suplemen"),
                    _buildHorizontalList(vitaminProducts),
                  ],

                  // --- SECTION 3: ALAT MEDIS ---
                  if (alatMedisProducts.isNotEmpty) ...[
                    _buildSectionTitle("🩺 Alat Medis"),
                    _buildHorizontalList(alatMedisProducts),
                  ],

                  // --- SECTION 4: OBAT LAINNYA ---
                  if (otherProducts.isNotEmpty) ...[
                    _buildSectionTitle("💊 Obat Lainnya"),
                    _buildHorizontalList(otherProducts),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Widget Judul Section
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  // Widget List Horizontal
  Widget _buildHorizontalList(List<Product> products) {
    return SizedBox(
      height: 260, // Tinggi area scroll horizontal
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal, // Scroll ke samping
        itemCount: products.length,
        separatorBuilder: (ctx, i) => const SizedBox(width: 12),
        itemBuilder: (ctx, i) {
          return SizedBox(
            width: 160, // Lebar setiap kartu
            child: ProductCard(product: products[i]),
          );
        },
      ),
    );
  }
}
