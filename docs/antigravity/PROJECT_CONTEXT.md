# Project Context — Elegancia

## Architecture
- **Pattern:** Feature-first Clean Architecture (`data` / `domain` / `ui`) combined with a `core` layer.
- **State Management:** `flutter_bloc` (Cubit pattern, e.g., `LoginCubit` + `LoginState`, `HomeCubit` + `HomeState` wrapping `BaseStates<T>` in `lib/features/common/base_states.dart`).
- **Dependency Injection:** `get_it` + `injectable` (`lib/core/di/di.dart`, generated `di.config.dart`, `network_module.dart`).
- **Navigation:** `MaterialPageRoute` factory getters in `lib/core/routes/app_router.dart`.
- **Networking:** `dio`, `pretty_dio_logger`, `retrofit`, `json_annotation` under `lib/features/network/` and `lib/core/constants/network_constants.dart`.

## Folder Structure
```text
lib/
├── main.dart
├── core/
│   ├── assets/
│   │   ├── app_images.dart
│   │   └── app_vectors.dart
│   ├── constants/
│   │   ├── auth_constants.dart
│   │   ├── home_constants.dart
│   │   └── network_constants.dart
│   ├── di/
│   │   ├── di.dart
│   │   ├── di.config.dart
│   │   └── network_module.dart
│   ├── routes/
│   │   └── app_router.dart
│   ├── shared_pref/
│   │   └── shared_pref_utils.dart
│   └── theme/
│       ├── app_colors.dart
│       └── app_theme.dart
└── features/
    ├── auth/
    │   ├── common/
    │   │   └── widgets/
    │   │       └── create_account_footer.dart
    │   ├── create_account/
    │   │   └── ui/
    │   │       └── view/
    │   │           └── create_account_screen.dart
    │   └── login/
    │       ├── data/
    │       ├── domain/
    │       └── ui/
    │           ├── view/
    │           │   └── login_screen.dart
    │           └── view_model/
    │               ├── login_cubit.dart
    │               └── login_state.dart
    ├── common/
    │   ├── base_states.dart
    │   └── widgets/
    │       ├── build_header_widget.dart
    │       ├── custom_text_field.dart
    │       └── primary_button.dart
    ├── ecommerce/
    │   ├── data/
    │   │   ├── mapper/
    │   │   └── repository/
    │   ├── domain/
    │   │   ├── entity/
    │   │   ├── repository/
    │   │   └── usecases/
    │   └── ui/
    │       ├── common/
    │       │   └── widgets/
    │       │       ├── app_search_bar.dart
    │       │       ├── category_card.dart
    │       │       ├── product_card.dart
    │       │       ├── product_shimmer_widget.dart
    │       │       ├── shimmer_widget.dart
    │       │       └── top_bar_widget.dart
    │       ├── main_tabs/
    │       │   └── main_tabs_screen.dart
    │       ├── products/
    │       │   ├── product_details_screen.dart
    │       │   ├── products_screen.dart
    │       │   └── widgets/
    │       │       └── cart_item_widget.dart
    │       ├── sub_category/
    │       │   └── ui/
    │       │       ├── view/
    │       │       │   └── sub_category_screen.dart
    │       │       └── view_model/
    │       └── tabs/
    │           ├── categories/
    │           │   └── ui/
    │           │       ├── view/
    │           │       │   └── categories_screen.dart
    │           │       └── view_model/
    │           │           ├── category_cubit.dart
    │           │           └── category_state.dart
    │           ├── home/
    │           │   └── ui/
    │           │       ├── view/
    │           │       │   └── home_screen.dart
    │           │       └── view_model/
    │           │           ├── home_cubit.dart
    │           │           └── home_state.dart
    │           ├── profile/
    │           │   └── ui/
    │           │       └── view/
    │           │           └── profile_screen.dart
    │           └── wishlist/
    │               └── wishlist_screen.dart
    ├── network/
    │   ├── api/
    │   ├── models/
    │   └── utils/
    └── splash/
        └── splash_screen.dart
```

## Theme & Design System
- **Colors (`lib/core/theme/app_colors.dart`):**
  - `AppColors.primary`: `#F9F8F6` (screen background)
  - `AppColors.onPrimary`: `#411605` (espresso brown — primary text, button background, bottom nav background, icons)
  - `AppColors.secondary`: `#CC411706` (80% opacity brown — secondary/subtitle & hint text)
  - `AppColors.tertiary`: `#FFFF5449` (error accent)
  - `AppColors.inputFill`: `#FFEDE9E4` (soft warm beige input fill)
  - `AppColors.white`: `#FFFFFFFF` (button/nav foreground text & product card surface)
- **Theme (`lib/core/theme/app_theme.dart`):**
  - `AppTheme.lightTheme` defines `scaffoldBackgroundColor`, `appBarTheme`, and `textTheme` (`titleLarge`, `titleMedium`, `titleSmall`, `displayLarge`, `displayMedium`, `displaySmall`, `bodySmall`, `bodyMedium`).
  - Note: `lib/main.dart` currently mounts `MaterialApp` without `theme: AppTheme.lightTheme`, so screens explicitly set `backgroundColor: AppColors.primary` and read styles from `AppTheme.lightTheme.textTheme`.
- **Assets:**
  - Images (`lib/core/assets/app_images.dart`): `appLogo` (`assets/images/elegancia_app_logo.png`), `appWordLogo` (`assets/images/elegancia_word_logo.png`).
  - Vectors (`lib/core/assets/app_vectors.dart`): `passwordClosedEye`, `passwordOpenEye`, `addToCart`, `favorite`, `inFavorite`, `inCart`, `cart`, `search`, `categoryTab`, `homeTab`, `profileTab`, `wishlistTab`, `shoppingBag`, `clotheHanger`, `star`.

## Shared Widgets Location
- General shared widgets: `lib/features/common/widgets/`
- Auth shared widgets: `lib/features/auth/common/widgets/`
- E-commerce shared widgets: `lib/features/ecommerce/ui/common/widgets/`

## Implementation Conventions
- Keep UI decoupled from API/business logic unless explicitly requested.
- Prefer responsive sizing (`LayoutBuilder`, `ConstrainedBox`, `SingleChildScrollView`, `SafeArea`, `Wrap`, `IntrinsicHeight`) over hardcoded screen dimensions.
- Use `const` constructors where possible and follow `package:flutter_lints/flutter.yaml`.

## Existing Dependencies (`pubspec.yaml`)
- `flutter_svg`: SVG rendering for vector icons.
- `flutter_bloc`: Cubit/Bloc state management.
- `get_it`, `injectable`: Dependency injection.
- `dio`, `pretty_dio_logger`, `retrofit`, `json_annotation`: Networking & serialization.
- `shared_preferences`: Local key-value persistence.
- `fluttertoast`: Toast notifications.
- `logger`: Logging.
- `cupertino_icons`: iOS-style icons.
