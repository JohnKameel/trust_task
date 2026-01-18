class AddToCartRequest {
  final String guestId;
  final List<CartItemRequest> items;

  AddToCartRequest({required this.guestId, required this.items});

  Map<String, dynamic> toJson() => {
    "guest_id": guestId,
    "items": items.map((i) => i.toJson()).toList(),
  };
}

class CartItemRequest {
  final int productId;
  final int quantity;
  final List<AddonState> addons;

  CartItemRequest({
    required this.productId,
    required this.quantity,
    required this.addons,
  });

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "quantity": quantity,
    "addons": addons.map((a) => a.toJson()).toList(),
  };
}

class AddonState {
  final int? id;
  final String name;
  final String price;

  AddonState({this.id, required this.name, required this.price});

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "price": price};
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddonState && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
