import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Giỏ hàng (${cart.items.length})")),
      body: cart.items.isEmpty
          ? Center(child: Text("Chưa có sản phẩm nào trong giỏ"))
          : ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, i) {
                final item = cart.items[i];
                return ListTile(
                  leading: Image.network(item.product.thumbnail, width: 50),
                  title: Text(item.product.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ').format(item.product.price), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("Số lượng: ${item.quantity}"),
                      Text("Tồn kho: ${item.product.stock}"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () => cart.updateQuantity(item.product.id, item.quantity - 1),
                      ),
                      Text("${item.quantity}"),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () => cart.updateQuantity(item.product.id, item.quantity + 1),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => cart.removeItem(item.product.id),
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        height: 120,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(color: Colors.blue[50]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tổng thanh toán:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ').format(cart.total), style: TextStyle(fontSize: 22, color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: cart.items.isEmpty ? null : () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Xác nhận thanh toán"),
                    content: Text("Bạn có chắc muốn thanh toán ${NumberFormat.currency(locale: 'vi_VN', symbol: 'VNĐ').format(cart.total)}?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Hủy"),
                      ),
                      TextButton(
                        onPressed: () {
                          cart.clearCart(); // Giả sử thêm method clearCart
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Thanh toán thành công!")),
                          );
                        },
                        child: Text("Thanh toán"),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(double.infinity, 40),
              ),
              child: Text("Thanh toán", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}