# Elegancia

A modern Flutter e-commerce mobile application built with **Feature-First Clean Architecture**, **Cubit (`flutter_bloc`)** state management, **Retrofit / Dio** networking, and **GetIt / Injectable** dependency injection.

![Flutter](https://img.shields.io/badge/Flutter-Stable-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.13.7-0175C2?logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State%20Management-Cubit%20(%60flutter__bloc%60)-blue)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-411605)

---

## Overview

**Elegancia** is a mobile fashion and lifestyle shopping application designed to deliver a clean, responsive browsing and purchasing experience across Android and iOS devices.

- **What it does:** Connects to a RESTful e-commerce backend to handle user onboarding, session persistence, category and subcategory navigation, product discovery, detailed product views, and live shopping cart management.
- **Problem it solves:** Provides shoppers with an intuitive storefront to discover products across structured categories, inspect pricing/discounts and ratings, and manage cart quantities in real time while maintaining clean separation of concerns in the codebase.
- **Target users:** Online shoppers looking for a streamlined mobile retail experience, as well as Flutter developers reviewing a modular Clean Architecture e-commerce implementation.

---

## Features

### Implemented Features
- **Splash & Persistent Auto-Login:** Displays the branded splash screen on launch, checks `SharedPreferences` for a persisted JWT token and user name, and routes directly to the main storefront or login screen.
- **User Authentication (Login & Sign Up):** Dedicated `LoginScreen` and `SignUpScreen` backed by `LoginCubit` and `SignUpCubit`, featuring password visibility toggles, loading indicators, toast feedback, and local token persistence upon login.
- **Main Tab Navigation Shell:** `MainTabsScreen` hosts a persistent 4-tab bottom navigation bar (`Home`, `Categories`, `Wishlist`, `Profile`) backed by an `IndexedStack`.
- **Home Storefront:**
  - Branded top bar with quick cart access (`TopBarWidget`) and search input (`AppSearchBar`).
  - Peeking promotional banner carousel with animated pagination dots (`PageView.builder`).
  - Horizontal **Explore Our Categories** list loaded from the backend via `HomeCubit`.
  - Responsive **Selected For You** product grid (2 columns on phones, 3 columns on wider screens) with favorite toggles and live cart state synced via `CartCubit`.
- **Categories & Subcategories Browsing:**
  - `CategoriesScreen` fetches categories via `CategoryCubit` and navigates to `SubCategoryScreen`.
  - `SubCategoryScreen` loads category-specific subcategories via `SubCategoryCubit` in a responsive grid.
- **Filtered Product List & Product Details:**
  - `ProductsScreen` displays products filtered by category with shimmer loading placeholders and live cart add/remove actions.
  - `ProductDetailsScreen` displays product imagery, brand, price, discounted price, rating, description, favorite toggle, live cart quantity stepper (`QuantitySelector`), and dynamic total price synced with `CartCubit`.
- **Shopping Cart Management:** `CartScreen` displays cart items (`CartItemWidget`) with per-item loading overlays, quantity increment/decrement, item removal, and formatted total cart price calculation.
- **Profile & Sign-Out:** `ProfileScreen` greets the authenticated user by name, provides account menu sections, and clears persisted `SharedPreferences` data on sign-out.
- **Loading & Image Optimization:** Uses `cached_network_image` with `shimmer` skeleton loaders (`AppShimmer`, `ShimmerBox`, `ProductShimmerWidget`) and `flutter_svg` vector icons.

> **Note:** `WishlistScreen` is currently a placeholder (no favorites API endpoint is integrated), `AppSearchBar` does not yet filter or query a search endpoint, and Checkout / Profile secondary buttons display placeholder UI actions.

---

## Screenshots

No application screenshots are currently stored in the repository. Placeholders are provided below for future captures:

| Splash & Login | Sign Up | Home Screen |
| :---: | :---: | :---: |
| *Screenshot placeholder (`Splash` / `Login`)* | *Screenshot placeholder (`Sign Up`)* | *Screenshot placeholder (`Home`)* |

| Categories | Subcategories | Product Details | Cart |
| :---: | :---: | :---: | :---: |
| *Screenshot placeholder (`Categories`)* | *Screenshot placeholder (`Subcategories`)* | *Screenshot placeholder (`Product Details`)* | *Screenshot placeholder (`Cart`)* |

---

## Technologies & Packages

- **Framework & Language:** Flutter (`stable` channel) & Dart (`^3.13.7`)
- **Architecture:** Feature-First Clean Architecture (`data`, `domain`, `ui` layers) + Repository Pattern + DTO-to-Entity Mappers
- **State Management:** `flutter_bloc` (Cubit pattern) with a shared `BaseStates<T>` status wrapper (`initial`, `loading`, `success`, `error`)
- **Dependency Injection:** `get_it` + `injectable` (code-generated service locator in `lib/core/di/di.config.dart`)
- **Networking & Serialization:** `dio`, `retrofit`, `pretty_dio_logger`, `json_annotation`
- **Local Storage:** `shared_preferences` (`SharedPrefUtils` for JWT `token` and `name`)
- **UI & Media:** `cached_network_image`, `flutter_svg`, `shimmer`, `fluttertoast`, `google_fonts`, `cupertino_icons`, `flutter_launcher_icons`
- **Navigation:** Imperative `MaterialPageRoute` factory routes (`AppRouter`) and contextual `Navigator.push` transitions

---

## Project Architecture

Elegancia follows a **Feature-First Clean Architecture** approach split into `core` utilities and independent `features`:

- **`core/`**: Application-wide configuration, including asset constants (`AppImages`, `AppVectors`), string/API constants, Dependency Injection (`di.dart`, `network_module.dart`), route definitions (`AppRouter`), local storage helper (`SharedPrefUtils`), and theme tokens (`AppColors`, `AppTheme`).
- **`features/`**: Modular feature packages (`auth`, `cart`, `ecommerce`, `network`, `splash`, `common`), each separated into:
  - **`data/`**: Remote data sources, repository implementations, and DTO-to-domain mappers.
  - **`domain/`**: Pure business entities, abstract repository contracts, and use cases.
  - **`ui/`**: Screens (`view/`), shared feature widgets (`widgets/`), and Cubit state management (`view_model/`).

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
    │   ├── common/widgets/
    │   ├── login/
    │   │   ├── data/
    │   │   ├── domain/
    │   │   └── ui/ (view/, view_model/)
    │   └── sign_up/
    │       ├── data/
    │       ├── domain/
    │       └── ui/ (view/, view_model/)
    ├── cart/
    │   ├── data/ (mapper/, repository/)
    │   ├── domain/ (entity/, repository/, usecases/)
    │   └── ui/ (view/, view_model/)
    ├── common/
    │   ├── base_states.dart
    │   └── widgets/
    ├── ecommerce/
    │   ├── data/ (mapper/, repository/)
    │   ├── domain/ (entity/, repository/, usecases/)
    │   └── ui/
    │       ├── common/widgets/
    │       ├── main_tabs/
    │       ├── products/ (products_screen.dart, product_details_screen.dart, widgets/)
    │       ├── sub_category/ui/ (view/, view_model/)
    │       └── tabs/
    │           ├── categories/ui/ (view/, view_model/)
    │           ├── home/ui/ (view/, view_model/)
    │           ├── profile/ui/view/
    │           └── wishlist/
    ├── network/
    │   ├── api/ (api_services.dart, api_services.g.dart)
    │   ├── models/ (request/, response/)
    │   └── utils/ (api_result.dart, dio_exception_handler.dart)
    └── splash/
        └── splash_screen.dart
```

---

## Installation & Setup

### Prerequisites
- Flutter SDK (`stable` channel) with Dart SDK `^3.13.7`
- Android Studio / Xcode or VS Code with an Android/iOS emulator or physical device

### Steps
1. **Clone the repository:**
   ```bash
   git clone https://github.com/abdulrhmankhalifa/elegancia-e-commerce.git
   ```
2. **Navigate to the project directory:**
   ```bash
   cd elegancia-e-commerce
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```
4. **API configuration:**
   No `.env` file or API key setup is required. The backend base URL (`https://ecommerce.routemisr.com/api/v1/`) is preconfigured in `lib/core/di/network_module.dart`.
5. **(Optional) Re-run code generation if modifying DI or Retrofit services:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
6. **Run the application:**
   ```bash
   flutter run
   ```

---

## API & Data Sources

The app communicates with the Route E-Commerce REST API (`https://ecommerce.routemisr.com/api/v1/`) using **Retrofit** (`ApiServices`) and **Dio** (`NetworkModule`).

### Endpoints (`lib/core/constants/network_constants.dart`)

| Feature | Method | Endpoint | Purpose |
| :--- | :--- | :--- | :--- |
| **Auth** | `POST` | `auth/signin` | Authenticate user and receive JWT token |
| **Auth** | `POST` | `auth/signup` | Register a new user account |
| **Catalog** | `GET` | `categories` | Fetch all store categories |
| **Catalog** | `GET` | `categories/{categoryId}/subcategories` | Fetch subcategories for a category |
| **Products** | `GET` | `products` | Fetch products (with optional `categoryId` query) |
| **Cart** | `GET` | `cart` | Fetch current user's shopping cart |
| **Cart** | `POST` | `cart` | Add a product to the cart |
| **Cart** | `PUT` | `cart/{productId}` | Update quantity for a cart item |
| **Cart** | `DELETE` | `cart/{productId}` | Remove an item from the cart |

### Networking Organization
- **`AuthInterceptor` (`lib/core/di/network_module.dart`):** Reads the persisted JWT token from `SharedPrefUtils` and attaches it in the `token` request header.
- **`PrettyDioLogger`:** Logs request headers/bodies and response bodies in debug builds (`kDebugMode`).
- **Error Handling (`ApiResult` & `dioExceptionHandler`):** Wraps responses in `SuccessApiResult<T>` or `ErrorApiResult<T>`, distinguishing connectivity/timeout issues (`NetworkError`) from server HTTP errors (`ServerError`).

---

## Dependencies

### Runtime Dependencies (`pubspec.yaml`)
| Package | Version | Purpose |
| :--- | :--- | :--- |
| `flutter_bloc` | `^9.1.2` | Cubit-based state management |
| `get_it` | `^9.3.0` | Service locator for dependency injection |
| `injectable` | `^3.0.0` | Annotations for DI code generation |
| `dio` | `^5.11.1` | HTTP client with interceptor support |
| `retrofit` | `^4.10.0` | Type-safe REST API client generation |
| `json_annotation` | `^4.12.0` | JSON serialization annotations |
| `pretty_dio_logger` | `^1.4.0` | Formatted HTTP logging in debug mode |
| `shared_preferences` | `^2.5.6` | Key-value persistence for auth token and user name |
| `cached_network_image` | `^4.1.1` | Network image loading and caching |
| `flutter_svg` | `^2.5.1` | SVG icon rendering |
| `shimmer` | `^4.0.0` | Skeleton loading animations |
| `fluttertoast` | `^10.0.3` | Toast notifications for user feedback |
| `google_fonts` | `^9.0.0` | Typography support |
| `logger` | `^2.8.0` | Structured application logging |
| `cupertino_icons` | `^1.0.8` | iOS-style icon set |

### Development Dependencies
| Package | Version | Purpose |
| :--- | :--- | :--- |
| `flutter_lints` | `^6.0.0` | Recommended Dart/Flutter lint rules |
| `build_runner` | `^2.15.1` | Code generation runner |
| `injectable_generator` | `^3.0.2` | Generates `di.config.dart` |
| `retrofit_generator` | `^10.3.3` | Generates `api_services.g.dart` |
| `json_serializable` | `^6.15.2` | JSON serialization code generator |
| `flutter_launcher_icons` | `^0.14.4` | App launcher icon generation |

---

## Future Improvements

The following enhancements are not currently implemented and represent logical next steps for the project:

- **Release-Mode Auth Interceptor:** Move `AuthInterceptor` registration outside `if (kDebugMode)` in `lib/core/di/network_module.dart` so authenticated requests include the JWT `token` header in release builds as well.
- **Wishlist Integration:** Connect `WishlistScreen` and product favorite toggles to backend wishlist endpoints (or local persistence).
- **Search & Filtering:** Wire `AppSearchBar` on `HomeScreen` and `CategoriesScreen` to live product/category filtering and search results.
- **Checkout & Payment Flow:** Implement shipping address selection and payment processing from `CartScreen`.
- **Profile Sub-Screens & Forgot Password:** Implement **Update Information**, **About Us**, **Help**, **Contact Us**, and password recovery flows.
- **Theme Wiring & Automated Tests:** Pass `AppTheme.lightTheme` directly to `MaterialApp` in `lib/main.dart`, resolve existing `flutter analyze` warnings, and add unit, Cubit, and widget tests.

---

## Author

**Abdulrhman Ahmed**
- GitHub: [https://github.com/abdulrhmankhalifa](https://github.com/abdulrhmankhalifa)

---

## License

This repository does not currently include a `LICENSE` file. All rights remain with the author until a license is added.
