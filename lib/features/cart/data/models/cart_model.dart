class CartModel {
  final List<CartItem> items;
  final String totalPrice;
  final String vat;
  final String totalPriceWithTax;
  final int totalItems;

  CartModel({
    required this.items,
    required this.totalPrice,
    required this.vat,
    required this.totalPriceWithTax,
    required this.totalItems,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      items: (json['cart_items'] as List)
          .map((i) => CartItem.fromJson(i))
          .toList(),
      totalPrice: json['total_price'].toString(),
      vat: json['VAT'].toString(),
      totalPriceWithTax: json['total_price_with_tax'].toString(),
      totalItems: json['total_items'] ?? 0,
    );
  }
}

class CartItem {
  final int productId;
  final String productNameAr;
  final String productNameEn;
  final int quantity;
  final String price;
  final String image;
  final List<CartAddon> addons;

  CartItem({
    required this.productId,
    required this.productNameAr,
    required this.productNameEn,
    required this.quantity,
    required this.price,
    required this.image,
    required this.addons,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['product_id'],
      productNameAr: json['product_name_ar'],
      productNameEn: json['product_name_en'],
      quantity: json['quantity'],
      price: json['price'].toString(),
      image: json['image'],
      addons: (json['addons'] as List)
          .map((a) => CartAddon.fromJson(a))
          .toList(),
    );
  }
}

class CartAddon {
  final String name;
  final String price;

  CartAddon({required this.name, required this.price});

  factory CartAddon.fromJson(Map<String, dynamic> json) {
    return CartAddon(name: json['name'], price: json['price'].toString());
  }
}
