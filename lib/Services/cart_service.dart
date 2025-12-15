import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  // Sesuaikan IP Address Anda
  final String baseUrl = "http://192.168.100.41/apotek_api";

  // Ambil User ID dari sesi login lokal
  Future<String?> _getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_id');
  }

  // 1. GET Cart
  Future<List<dynamic>> getCart() async {
    String? userId = await _getUserId();
    if (userId == null) return [];

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/get_cart.php"),
        body: {"user_id": userId},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print("Error getCart: $e");
      return [];
    }
  }

  // 2. ADD to Cart
  Future<bool> addToCart(String productId) async {
    String? userId = await _getUserId();
    if (userId == null) return false;

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/add_to_cart.php"),
        body: {
          "user_id": userId,
          "product_id": productId,
        },
      );
      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      print("Error addToCart: $e");
      return false;
    }
  }

  // 3. REMOVE Item
  Future<bool> removeFromCart(String cartItemId) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/delete_cart_item.php"),
        body: {"cart_item_id": cartItemId},
      );
      final data = jsonDecode(response.body);
      return data['success'] == true;
    } catch (e) {
      print("Error removeFromCart: $e");
      return false;
    }
  }
}
