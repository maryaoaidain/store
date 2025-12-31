import 'package:flutter/material.dart';


class ProductDetailsScreen extends StatelessWidget {
  final dynamic product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['title'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: product['id'],
              child: SizedBox(
                height: 250,
                child: PageView.builder(
                  itemCount: product['images'].length,
                  itemBuilder: (context, index) {
                    return Image.network(
                      product['images'][index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['title'],
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Price: \$${product['price']}"),
                  Text("Discount: ${product['discountPercentage']}%"),
                  Text("Rating: ⭐ ${product['rating']}"),
                  const SizedBox(height: 10),
                  Text(product['description']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
