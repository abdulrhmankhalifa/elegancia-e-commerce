import 'dart:ui';

abstract final class HomeConstants {
  static const String searchHint = 'What do you search for?';
  static const String exploreCategories = 'Explore Our Categories';
  static const String allCategories = 'All Categories';
  static const String selectedForYou = 'Selected For You';

  static const List<MockBannerItem> banners = [
    MockBannerItem(
      title: 'SALE',
      subtitle: 'Up to 50% Off',
      backgroundColor: Color(0xFFD6454D),
      accentColor: Color(0xFFFF6B6B),
    ),
    MockBannerItem(
      title: 'NEW SEASON',
      subtitle: 'Autumn Collection',
      backgroundColor: Color(0xFF5A2D1B),
      accentColor: Color(0xFF8C5843),
    ),
    MockBannerItem(
      title: 'ESSENTIALS',
      subtitle: 'Curated Classics',
      backgroundColor: Color(0xFF8E6D53),
      accentColor: Color(0xFFB59378),
    ),
  ];

  static const List<MockCategoryItem> categories = [
    MockCategoryItem(id: 'women', title: 'Women'),
    MockCategoryItem(id: 'men', title: 'Men'),
    MockCategoryItem(id: 'shoes', title: 'Shoes'),
    MockCategoryItem(id: 'accessories', title: 'Accessories'),
  ];

  static const List<MockProductItem> selectedProducts = [
    MockProductItem(
      id: 'p1',
      title: 'Woman Brown Long Sleeve Tunic',
      subtitle: 'LT.CAMEL',
      price: '1299 EGP',
      oldPrice: '1500 EGP',
      rating: '4.5',
    ),
    MockProductItem(
      id: 'p2',
      title: 'Woman Brown Long Sleeve Tunic',
      subtitle: 'LT.CAMEL',
      price: '1299 EGP',
      oldPrice: '1500 EGP',
      rating: '4.5',
    ),
    MockProductItem(
      id: 'p3',
      title: 'Woman Brown Long Sleeve Tunic',
      subtitle: 'LT.CAMEL',
      price: '1299 EGP',
      oldPrice: '1500 EGP',
      rating: '4.5',
    ),
    MockProductItem(
      id: 'p4',
      title: 'Woman Brown Long Sleeve Tunic',
      subtitle: 'LT.CAMEL',
      price: '1299 EGP',
      oldPrice: '1500 EGP',
      rating: '4.5',
    ),
  ];
}

class MockBannerItem {
  const MockBannerItem({
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.accentColor,
    this.imageAsset,
  });

  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color accentColor;
  final String? imageAsset;
}

class MockCategoryItem {
  const MockCategoryItem({
    required this.id,
    required this.title,
    this.imageAsset,
  });

  final String id;
  final String title;
  final String? imageAsset;
}

class MockProductItem {
  const MockProductItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    this.oldPrice,
    required this.rating,
    this.imageAsset,
  });

  final String id;
  final String title;
  final String subtitle;
  final String price;
  final String? oldPrice;
  final String rating;
  final String? imageAsset;
}
