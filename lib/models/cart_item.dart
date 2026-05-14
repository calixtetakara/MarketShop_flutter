class CartItem {
  final int? id;
  final int productId;
  final String title;
  final double price;
  int quantity;
  final String image;

  CartItem({
    this.id,
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'title': title,
      'price': price,
      'quantity': quantity,
      'image': image,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      productId: map['productId'],
      title: map['title'],
      price: map['price'],
      quantity: map['quantity'],
      image: map['image'],
    );
  }

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      productId: productId,
      title: title,
      price: price,
      quantity: quantity ?? this.quantity,
      image: image,
    );
  }
}