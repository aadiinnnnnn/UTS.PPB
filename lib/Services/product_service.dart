import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/product_model.dart';

class ProductService {
  final String baseUrl = "http://192.168.100.41/apotek_api";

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
  Future<bool> addProduct(String name, String price, String description,
      String imageUrl, String categoryId, bool isPopular) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/add_product.php"),
        body: {
          "name": name,
          "price": price,
          "description": description,
          "image_url": imageUrl,
          "category_id": categoryId, // Kirim Kategori
          "is_popular":
              isPopular ? '1' : '0', // Kirim 1 jika true, 0 jika false
        },
      );

      // ... sisa kode sama ...
      final data = jsonDecode(response.body);
      return data['success'] == true;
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
