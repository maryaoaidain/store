import 'dart:convert';
import 'package:flutter/material.dart';
import "package:http/http.dart" as http;

import '../widgets/app_drawer.dart';
import 'product_details_screen.dart';


class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  Future<List<dynamic>> fetchProducts() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products'));
    final data = json.decode(response.body);
    return data['products'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: const Text("All Products")),
      body: FutureBuilder(
        future: fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text("No products found"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];

              return Hero(
                tag: p['id'],
                child: Card(
                  margin: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: Image.network(p['thumbnail'], width: 60),
                    title: Text(p['title']),
                    subtitle: Text("\$${p['price']}"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailsScreen(product: p),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
