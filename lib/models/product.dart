class Product {

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.stock,
  });
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final int stock;
}

class CartItem {

  CartItem({
    required this.product,
    this.quantity = 1,
  });
  final Product product;
  int quantity;

  double get subtotal => product.price * quantity;
}
