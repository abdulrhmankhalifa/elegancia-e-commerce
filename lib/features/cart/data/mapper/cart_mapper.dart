import 'package:elegancia/features/ecommerce/data/mapper/product_mapper.dart';
import 'package:elegancia/features/network/models/response/cart/cart_dm.dart';
import 'package:injectable/injectable.dart';

import '../../../ecommerce/domain/entity/product.dart';
import '../../domain/entity/cart.dart';

@injectable
class CartMapper {
  final ProductMapper productMapper;
  CartMapper(this.productMapper);

  Cart mapCart(CartDm? cart) {
    Map<String, Product> products = {};
    if (cart == null) {
      return Cart(totalCartPrice: 0, products: products);
    }
    cart.products?.forEach((entry) {
      if (entry.product != null) {
        final mappedProduct = productMapper.toEntity(entry.product);
        final int effectivePrice =
            (entry.product?.price != null && entry.product!.price! > 0)
            ? entry.product!.price!
            : (entry.price ?? 0);
        final int qty = entry.count ?? 0;

        final String productId = mappedProduct.id.isNotEmpty
            ? mappedProduct.id
            : (entry.product?.id ?? entry.sId ?? '');

        final product = Product(
          sold: mappedProduct.sold,
          images: mappedProduct.images,
          ratingsQuantity: mappedProduct.ratingsQuantity,
          title: mappedProduct.title,
          description: mappedProduct.description,
          quantity: mappedProduct.quantity,
          price: effectivePrice,
          brand: mappedProduct.brand,
          imageCover: mappedProduct.imageCover,
          ratingsAverage: mappedProduct.ratingsAverage,
          id: productId,
          priceAfterDiscount: mappedProduct.priceAfterDiscount,
          cartQty: qty,
          totalCartPrice: qty * effectivePrice,
        );

        if (product.id.isNotEmpty) {
          products[product.id] = product;
        }
      }
    });
    return Cart(totalCartPrice: cart.totalCartPrice ?? 0, products: products);
  }
}
