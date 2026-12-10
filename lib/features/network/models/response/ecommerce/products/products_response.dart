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
        ? new Metadata.fromJson(json['metadata'])
        : null;
    if (json['data'] != null) {
      products = <ProductsDm>[];
      json['data'].forEach((v) {
        products!.add(new ProductsDm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
