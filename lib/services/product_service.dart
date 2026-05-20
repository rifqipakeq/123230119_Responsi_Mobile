import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductService {
  static const String baseUrl = 'https://kitsu.io/api/edge/anime';

  Future<List<Product>> getProducts({int limit = 20, int skip = 0}) async {
    final response = await http.get(
      Uri.parse('$baseUrl?page[limit]=$limit&page[offset]=$skip'),
      headers: {'Accept': 'application/vnd.api+json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List items = data['data'] ?? [];
      return items.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat anime: ${response.statusCode}');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl?filter[text]=${Uri.encodeComponent(query)}&page[limit]=20'),
      headers: {'Accept': 'application/vnd.api+json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List items = data['data'] ?? [];
      return items.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mencari anime: ${response.statusCode}');
    }
  }

}
