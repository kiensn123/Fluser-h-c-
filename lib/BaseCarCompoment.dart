import 'package:flutter/material.dart';

class BaseCardComponent extends StatelessWidget {
  // 1. Dữ liệu cần truyền vào
  final String title;
  final String content;

  // 2. Constructor để nhận dữ liệu (thường dùng named parameters và key)
  const BaseCardComponent({
    super.key,
    required this.title, // Bắt buộc phải truyền
    required this.content, // Bắt buộc phải truyền
  });

  // 3. Xây dựng giao diện
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // Độ nổi của card
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Giữ kích thước cột nhỏ nhất có thể
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Hiển thị dữ liệu 'title'
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 8), // Khoảng cách
            // Hiển thị dữ liệu 'content'
            Text(
              content,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}