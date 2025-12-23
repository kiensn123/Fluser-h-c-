import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';
import '../core/models/product.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];

  Future<void> loadProducts() async {
    final db = await DatabaseHelper.database;
    final result = await db.query('products');

    setState(() {
      products = result.map((e) => Product.fromMap(e)).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ListTile(
            title: Text(p.name),
            subtitle: Text(p.description),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('\$${p.price}'),
                Text('⭐ ${p.rating}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
