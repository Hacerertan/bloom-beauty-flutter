import 'package:flutter/material.dart';
import '../models/product.dart';
import '../cart.dart';

class DetailPage extends StatelessWidget {
  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Image.network(
                product.image,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 15),
            Text(
              "${product.price.toStringAsFixed(2)} ₺",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.pink,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
              onPressed: () {
  cartItems.add(product);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Ürün sepete eklendi."),
    ),
  );
},
                child: const Text("Sepete Ekle"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}