import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/providers.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text('Snack Shop (${cart.length}) 🍿')),
      body: productsAsync.when(
        data: (products) => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.9, crossAxisSpacing: 16, mainAxisSpacing: 16
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(product['image'] ?? '🛍️', style: const TextStyle(fontSize: 40)),
                  Text(product['name'] ?? 'Unknown', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("\$${product['price'] ?? 0}"),
                  TextButton(
                    onPressed: () => notifier.addToCart(product),
                    child: const Text("Add to Cart"),
                  )
                ],
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
      bottomSheet: cart.isNotEmpty ? Container(
        padding: const EdgeInsets.all(16),
        color: Colors.red[900],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total: \$${notifier.total.toStringAsFixed(2)}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {
                 notifier.clearCart();
                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Order Placed!")));
              },
              child: const Text("Checkout", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ) : null,
    );
  }
}