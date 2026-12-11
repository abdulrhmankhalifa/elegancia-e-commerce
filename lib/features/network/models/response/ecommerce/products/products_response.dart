// ignore_for_file: unnecessary_this

import '../common/metadata.dart';
import '../products/products_dm.dart';

class ProductsResponse {
  int? results;
  Metadata? metadata;
  List<ProductsDm>? products;

  ProductsResponse({this.results, this.metadata, this.products});

  ProductsResponse.fromJson(Map<String, dynamic> json) {
    results = json['results'];
    metadata = json['metadata'] != null
        ? Metadata.fromJson(json['metadata'])
        : null;
    if (json['data'] != null) {
      products = <ProductsDm>[];
      json['data'].forEach((v) {
        products!.add(ProductsDm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['results'] = this.results;
    if (this.metadata != null) {
      data['metadata'] = this.metadata!.toJson();
    }
    if (this.products != null) {
      data['data'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
