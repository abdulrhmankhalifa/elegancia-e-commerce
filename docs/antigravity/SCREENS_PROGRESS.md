# Screens Progress

| Screen | Status | File Location | Reusable Widgets Used | Notes |
| --- | --- | --- | --- | --- |
| Splash Screen | Existing | `lib/features/splash/splash_screen.dart` | None | Displays `AppImages.appLogo` on `AppColors.primary` and navigates to `AppRouter.login` after 3s. |
| Login Screen | UI Implemented + Cubit Wired | `lib/features/auth/login/ui/view/login_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma login screenshot; wired to `LoginCubit` and `AppRouter.mainTabs`; Forget Password / Create Account links remain placeholders. |
| Create Account Screen | UI Implemented | `lib/features/auth/create_account/ui/view/create_account_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma Create Account screenshot; local password & confirm-password visibility toggles; UI-only (no API or navigation wiring). |
| Main Tabs Screen | UI Implemented | `lib/features/ecommerce/ui/main_tabs/main_tabs_screen.dart` | None | Hosts the 4-tab SVG bottom navigation bar (`Home`, `Categories`, `Wishlist`, `Profile`) with `HomeScreen`, `CategoriesScreen`, `WishlistScreen`, and `ProfileScreen`. |
| Home Screen | UI Implemented + Cubit Wired | `lib/features/ecommerce/ui/tabs/home/ui/view/home_screen.dart` | `AppSearchBar`, `CategoryCard`, `ProductCard` | Wired to `HomeCubit` for categories & products; banner carousel uses `HomeConstants.banners` placeholders. |
| Categories Screen | UI Implemented + Cubit Wired | `lib/features/ecommerce/ui/tabs/categories/ui/view/categories_screen.dart` | `TopBarWidget`, `AppSearchBar`, `CategoryCard`, `AppShimmer` | Wired to `CategoryCubit` for categories API; card tap navigation pending. |
| Sub Category Screen | UI Implemented + Cubit Wired | `lib/features/ecommerce/ui/sub_category/ui/view/sub_category_screen.dart` | `CategoryCard`, `AppShimmer` | Moved to `sub_category/` and wired to `SubCategoryCubit`. |
| Products List Screen | UI Implemented + Cubit Wired | `lib/features/ecommerce/ui/products/products_screen.dart` | `BuildHeaderWidget`, `ProductCard`, `ProductShimmerWidget` | Displays 2-column product grid wired to `HomeCubit` & `CartCubit`. |
| Product Details Screen | UI Implemented (Mock Data + Placeholders) | `lib/features/ecommerce/ui/products/product_details_screen.dart` | `PrimaryButton`, `ShimmerBox` | Matches Figma Product Details screenshot with top bar icons, hero image/placeholder, title/brand/price/rating, description, live total price + quantity stepper, `"Continue Shopping ->"` button, and bottom nav bar. |

## Remaining UI Work
- Wishlist tab, Search, and Forgot Password screens pending Figma screenshots.
- Replace temporary category/banner placeholders with real image assets or API URLs where applicable.

## Known UI Issues
- None identified statically in `CategoriesScreen`. Visual runtime verification on device/emulator not yet performed in this session.
- `AppTheme` uses the default system font family because no serif font asset is currently configured in `pubspec.yaml`.
