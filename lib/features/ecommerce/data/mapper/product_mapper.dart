import 'package:elegancia/features/ecommerce/domain/entity/product.dart';
import 'package:injectable/injectable.dart';

import '../../../network/models/response/ecommerce/categories/category_dm.dart';
import '../../../network/models/response/ecommerce/products/products_dm.dart';

@injectable
class ProductMapper {
  Product toEntity(ProductsDm? product) {
    return Product(
      sold: product?.sold ?? 0,
      images: product?.images ?? [],
      ratingsQuantity: product?.ratingsQuantity ?? 0,
      title: product?.title ?? '',
      description: product?.description ?? '',
      quantity: product?.quantity ?? 0,
      price: product?.price ?? 0,
      brand: product?.brand ?? CategoryDm(),
      imageCover: product?.imageCover ?? '',
      ratingsAverage: product?.ratingsAverage ?? 0.0,
      id: product?.id ?? '',
      priceAfterDiscount: product?.priceAfterDiscount ?? 0,
    );
  }

  List<Product> toEntityList(List<ProductsDm>? products) {
    return products?.map((product) => toEntity(product)).toList() ?? [];
  }
}
