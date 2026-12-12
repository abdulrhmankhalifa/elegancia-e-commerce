import 'package:elegancia/features/ecommerce/domain/entity/sub_category.dart';
import 'package:injectable/injectable.dart';

import '../../../network/models/response/ecommerce/categories/category_dm.dart';

@injectable
class SubCategoryMapper {
  SubCategory toEntity(CategoryDm subCategory) {
    return SubCategory(id: subCategory.sId ?? '', name: subCategory.name ?? '');
  }

  List<SubCategory> toEntityList(List<CategoryDm>? subCategories) {
    return subCategories
            ?.map((subCategory) => toEntity(subCategory))
            .toList() ??
        [];
  }
}
