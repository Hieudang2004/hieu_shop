import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Thay 'your_project_name' bằng tên project của bạn
import 'providers/cart_provider.dart'; 
import 'pages/login_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'DummyShop',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: LoginPage(),
      ), 
    ),
  );
}