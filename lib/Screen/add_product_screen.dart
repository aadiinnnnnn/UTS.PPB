import 'package:flutter/material.dart';
import '../Services/product_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil teks inputan user
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  bool _isLoading = false;

  void _submitData() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      ProductService service = ProductService();
      bool isSuccess = await service.addProduct(
        _nameController.text,
        _priceController.text,
        _descController.text,
      );

      setState(() {
        _isLoading = false;
      });

      if (isSuccess) {
        // Jika berhasil, kembali ke halaman Home dan kasih pesan sukses
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produk Berhasil Ditambahkan!')),
        );
        Navigator.pop(context, true); // true artinya data berubah
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menambah produk')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Obat Baru")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Nama Obat"),
                validator: (value) => value!.isEmpty ? "Harus diisi" : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: "Harga (Rp)"),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Harus diisi" : null,
              ),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: "Deskripsi"),
                maxLines: 3,
                validator: (value) => value!.isEmpty ? "Harus diisi" : null,
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submitData,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text("SIMPAN PRODUK"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
