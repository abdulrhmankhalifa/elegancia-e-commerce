class AddProductToCart {
  String? productId;
  AddProductToCart({this.productId});

  AddProductToCart.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productId'] = productId;
    return data;
  }
}
