import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../utils/formatters.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    if (orderProvider.orders.isEmpty) {
      return const Center(child: Text('Aucune commande pour le moment'));
    }

    return ListView.builder(
      itemCount: orderProvider.orders.length,
      itemBuilder: (ctx, i) {
        final order = orderProvider.orders[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.receipt),
            title: Text(order.orderNumber),
            subtitle: Text('${formatDate(order.date)} - ${order.items.length} article(s) - ${formatPrice(order.total)}'),
            onTap: () {
              Navigator.pushNamed(context, '/orderDetail', arguments: order);
            },
          ),
        );
      },
    );
  }
}