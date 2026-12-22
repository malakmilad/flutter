class CartModel {
  int? userId;
  List<CartProduct> cartProducts;
  CartModel({
    required this.userId,
    required this.cartProducts,
  });
  factory CartModel.fromJson(Map<String, dynamic> json) {
    List<dynamic> productsJson = json['cart_products'];
    List<CartProduct> products = productsJson
        .map((productJson) => CartProduct.fromJson(productJson))
        .toList();
    return CartModel(
      userId: json['user_id'],
      cartProducts: products,
    );
  }
}

class CartProduct {
  int? productId;
  int? quantity;
  CartProduct({
    required this.productId,
    required this.quantity,
  });
  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      productId: json['product_id'],
      quantity: json['quantity'],
    );
  }
}
