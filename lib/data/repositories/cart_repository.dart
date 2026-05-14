import '../database_helper.dart';
import '../../models/cart_item.dart';

class CartRepository {
  final DatabaseHelper dbHelper;

  CartRepository(this.dbHelper);

  Future<List<CartItem>> getCartItems() => dbHelper.getCartItems();

  Future<int> insertCartItem(CartItem item) => dbHelper.insertCartItem(item);

  Future<void> updateCartItem(CartItem item) => dbHelper.updateCartItem(item);

  Future<void> deleteCartItem(int id) => dbHelper.deleteCartItem(id);

  Future<void> clearCart() => dbHelper.clearCart();
}