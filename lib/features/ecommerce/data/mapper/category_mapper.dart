import 'package:injectable/injectable.dart';

import '../../../network/models/response/ecommerce/categories/category_dm.dart';
import '../../domain/entity/category.dart';

@injectable
class CategoryMapper {
  Category toEntity(CategoryDm categoryDm) {
    return Category(
      id: categoryDm.sId ?? "",
      name: categoryDm.name ?? "",
      image: categoryDm.image ?? "",
    );
  }

  List<Category> toEntityList(List<CategoryDm>? categories) {
    return categories?.map((category) => toEntity(category)).toList() ?? [];
  }
}
