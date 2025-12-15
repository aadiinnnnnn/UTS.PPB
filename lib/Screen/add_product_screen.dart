import 'package:flutter/material.dart';
import '../Services/product_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  final _imageController = TextEditingController();

  // Variabel untuk menyimpan pilihan user
  String _selectedCategory = '1'; // Default: Obat (1)
  bool _isPopular = false; // Default: Tidak Populer

  bool _isLoading = false;

  void _submitData() async {
    if (_nameController.text.isEmpty || _priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama dan Harga wajib diisi!')),
      );
      return;
    }

    setState(() => _isLoading = true);

    ProductService service = ProductService();
    bool success = await service.addProduct(
      _nameController.text,
      _priceController.text,
      _descController.text,
      _imageController.text,
      _selectedCategory, // Kirim kategori yang dipilih
      _isPopular, // Kirim status populer
    );

    setState(() => _isLoading = false);

    if (success) {
      if (!mounted) return;
      Navigator.pop(context, true); // Kembali ke Home & Refresh
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menambah produk')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk Baru')),
      body: SingleChildScrollView(
        // Agar bisa discroll jika keyboard muncul
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nama Produk'),
            ),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'Harga (Rp)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
            ),
            TextField(
              controller: _imageController,
              decoration: const InputDecoration(
                  labelText: 'Path Gambar (cth: assets/images/3.webp)'),
            ),

            const SizedBox(height: 20),

            // --- INPUT PILIHAN KATEGORI ---
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: '1', child: Text('Obat-obatan')),
                DropdownMenuItem(value: '2', child: Text('Vitamin & Suplemen')),
                DropdownMenuItem(value: '3', child: Text('Alat Medis')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 10),

            // --- INPUT POPULER (SWITCH) ---
            SwitchListTile(
              title: const Text("Tampilkan di 'Paling Populer'?"),
              value: _isPopular,
              activeColor: Colors.teal,
              onChanged: (val) {
                setState(() {
                  _isPopular = val;
                });
              },
            ),

            const SizedBox(height: 20),

            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _submitData,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: Colors.teal,
                    ),
                    child: const Text("SIMPAN PRODUK",
                        style: TextStyle(color: Colors.white)),
                  ),
          ],
        ),
      ),
    );
  }
}
