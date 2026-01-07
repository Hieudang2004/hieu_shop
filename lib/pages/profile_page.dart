import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              child: ClipOval(
                child: Image.asset(
                  'assets/images/avatar.jpg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Tên: Đặng Duy Hiếu",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Email: 22t1020114@husc.edu.vn",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text("Số điện thoại: 0366298308", style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text("Địa chỉ: Tp.Huế, Việt Nam", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
