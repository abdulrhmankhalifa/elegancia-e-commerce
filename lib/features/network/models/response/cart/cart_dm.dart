import 'package:elegancia/features/network/models/response/cart/cart_entry.dart';

class CartDm {
  String? sId;
  String? cartOwner;
  List<CartEntry>? products;
  String? createdAt;
  String? updatedAt;
  int? iV;
  int? totalCartPrice;

  CartDm({
    this.sId,
    this.cartOwner,
    this.products,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.totalCartPrice,
  });

  CartDm.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cartOwner = json['cartOwner'];
    if (json['products'] != null) {
      products = <CartEntry>[];
      json['products'].forEach((v) {
        products!.add(CartEntry.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    totalCartPrice = json['totalCartPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['cartOwner'] = cartOwner;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['totalCartPrice'] = totalCartPrice;
    return data;
  }
}
