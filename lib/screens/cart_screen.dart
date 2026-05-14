import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/formatters.dart';
import '../widgets/cart_line.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (ctx, cartProvider, _) {
        debugPrint("🎨 CartScreen build, items count = ${cartProvider.items.length}");
        if (cartProvider.items.isEmpty) {
          return const Center(child: Text('🛒 Votre panier est vide'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartProvider.items.length,
                itemBuilder: (ctx, i) => CartLine(
                  item: cartProvider.items[i],
                  onQuantityChanged: (newQty) {
                    cartProvider.updateQuantity(cartProvider.items[i], newQty);
                  },
                  onRemove: () {
                    cartProvider.removeItem(cartProvider.items[i]);
                  },
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(formatPrice(cartProvider.total), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/checkout'),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Passer commande'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}