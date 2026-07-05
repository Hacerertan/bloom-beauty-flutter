import 'package:flutter/material.dart';
import '../cart.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    double total = 0;

    for (var item in cartItems) {
      total += item.price;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sepetim"),
        backgroundColor: Colors.pink,
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                "Sepetiniz boş",
                style: TextStyle(fontSize: 20),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final product = cartItems[index];

                      return ListTile(
                        leading: Image.network(
                          product.image,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(product.name),
                        subtitle: Text(
                          "${product.price.toStringAsFixed(2)} ₺",
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Text(
                        "Toplam: ${total.toStringAsFixed(2)} ₺",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Siparişiniz oluşturuldu.",
                                ),
                              ),
                            );
                          },
                          child: const Text("Siparişi Tamamla"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}