import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../data/repositories/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository repository;
  List<CartItem> _items = [];

  CartProvider(this.repository) {
    loadCart();
  }

  List<CartItem> get items => _items;
  double get total => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  Future<void> loadCart() async {
    debugPrint("🔄 loadCart() appelé");
    _items = await repository.getCartItems();
    debugPrint("📦 Items chargés : ${_items.length}");
    notifyListeners();
  }

  Future<void> addProduct(Product product, int quantity) async {
    debugPrint("➕ addProduct DÉBUT : ${product.title}, qty: $quantity");
    final existingIndex = _items.indexWhere((i) => i.productId == product.id);
    if (existingIndex != -1) {
      debugPrint("✏️ Produit existant, mise à jour");
      final newQty = _items[existingIndex].quantity + quantity;
      final updatedItem = _items[existingIndex].copyWith(quantity: newQty);
      await repository.updateCartItem(updatedItem);
    } else {
      debugPrint("🆕 Nouveau produit, insertion");
      final newItem = CartItem(
        productId: product.id,
        title: product.title,
        price: product.price,
        quantity: quantity,
        image: product.image,
      );
      final id = await repository.insertCartItem(newItem);
      debugPrint("✅ Insertion réussie, id = $id");
    }
    debugPrint("🔄 Rechargement du panier après ajout");
    await loadCart();
    debugPrint("🏁 addProduct terminé");
  }

  Future<void> updateQuantity(CartItem item, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeItem(item);
    } else {
      final updated = item.copyWith(quantity: newQuantity);
      await repository.updateCartItem(updated);
      await loadCart();
    }
  }

  Future<void> removeItem(CartItem item) async {
    await repository.deleteCartItem(item.id!);
    await loadCart();
  }

  Future<void> clearCart() async {
    await repository.clearCart();
    await loadCart();
  }
}