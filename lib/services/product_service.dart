import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products'));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body)['products'];
      return data.map((json) => Product.fromJson(json)).toList();
    }
    return [];
  }
}