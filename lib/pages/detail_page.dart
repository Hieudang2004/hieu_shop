import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class DetailPage extends StatelessWidget {
  final Product product;
  DetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chi tiết sản phẩm")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.thumbnail, width: double.infinity, height: 300, fit: BoxFit.contain),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text(NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ').format(product.price), style: TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.w600)),
                  SizedBox(height: 10),
                  Text("Tồn kho: ${product.stock}", style: TextStyle(fontSize: 16)),
                  SizedBox(height: 20),
                  Text(product.description, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, minimumSize: Size(double.infinity, 50)),
          onPressed: () {
            context.read<CartProvider>().addToCart(product, 1);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Đã thêm vào giỏ hàng!"), duration: Duration(seconds: 1)),
            );
          },
          child: Text("THÊM VÀO GIỎ HÀNG", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}