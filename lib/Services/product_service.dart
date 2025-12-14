import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/product_model.dart'; // Pastikan nama folder 'Models' sesuai dengan project Anda (Huruf Besar/Kecil)

class ProductService {
  // ----------------------------------------------------------------------
  // PENTING: Ganti BASE URL sesuai device yang Anda gunakan!
  // ----------------------------------------------------------------------
  // Opsi 1: Jika pakai EMULATOR Android Studio (Default)
  final String baseUrl = "http://10.0.2.2/apotek_api";

  // Opsi 2: Jika pakai HP FISIK (Colok USB) / Genymotion
  // Ganti dengan IP Address Laptop Anda (Cek di CMD -> ketik: ipconfig)
  // final String baseUrl = "http://192.168.1.X/apotek_api";
  // ----------------------------------------------------------------------

  // 1. GET (READ) - Mengambil semua data obat
  Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/get_products.php"));

      if (response.statusCode == 200) {
        // Decode JSON menjadi List
        List<dynamic> body = jsonDecode(response.body);

        // Mapping dari JSON ke Object Product
        List<Product> products =
            body.map((dynamic item) => Product.fromJson(item)).toList();

        return products;
      } else {
        throw Exception('Gagal koneksi ke server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error mengambil data: $e');
    }
  }

  // 2. POST (CREATE) - Menambah obat baru
  Future<bool> addProduct(String name, String price, String description) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/add_product.php"),
        body: {
          "name": name,
          "price": price,
          "description": description,
          // Gambar default dikelola di PHP untuk saat ini
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return data['success'] ==
            true; // Mengembalikan true jika PHP bilang sukses
      } else {
        return false;
      }
    } catch (e) {
      print("Error addProduct: $e");
      return false;
    }
  }

  // 3. POST (UPDATE) - Mengedit obat yang sudah ada
  Future<bool> updateProduct(
      String id, String name, String price, String description) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/update_product.php"),
        body: {
          "product_id": id, // ID sangat penting untuk tahu mana yang diedit
          "name": name,
          "price": price,
          "description": description,
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return data['success'] == true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error updateProduct: $e");
      return false;
    }
  }

  // 4. POST (DELETE) - Menghapus obat
  Future<bool> deleteProduct(String id) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/delete_product.php"),
        body: {
          "product_id": id,
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return data['success'] == true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error deleteProduct: $e");
      return false;
    }
  }
}
