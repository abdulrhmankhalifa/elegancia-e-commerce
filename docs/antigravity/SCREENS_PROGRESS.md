# Screens Progress

| Screen | Status | File Location | Reusable Widgets Used | Notes |
| --- | --- | --- | --- | --- |
| Splash Screen | Existing | `lib/features/splash/splash_screen.dart` | None | Displays `AppImages.appLogo` on `AppColors.primary` and navigates to `AppRouter.login` after 3s. |
| Login Screen | UI Implemented + Cubit Wired | `lib/features/auth/login/ui/view/login_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma login screenshot; wired to `LoginCubit` and `AppRouter.mainTabs`; Forget Password / Create Account links remain placeholders. |
| Create Account Screen | UI Implemented | `lib/features/auth/create_account/ui/view/create_account_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma Create Account screenshot; local password & confirm-password visibility toggles; UI-only (no API or navigation wiring). |
| Main Tabs Screen | UI Implemented (Home Active, Other Tabs Placeholder) | `lib/features/ecommerce/main_tabs/main_tabs_screen.dart` | None | Hosts the 4-tab bottom navigation bar (`Home`, `Categories`, `Wishlist`, `Profile`) and `HomeScreen` at index 0. |
| Home Screen | UI Implemented (Mock Data + Placeholders) | `lib/features/ecommerce/tabs/home/ui/view/home_screen.dart` | `AppSearchBar`, `CategoryCard`, `ProductCard` | Matches Figma Home screenshot with peeking promo banner carousel, categories row, and 2-column (3 on tablet) product grid using temporary image placeholders. |

## Remaining UI Work
- Categories tab, Wishlist tab, Profile tab, Cart, Search, Product Details, and Forgot Password screens pending Figma screenshots.
- Replace temporary banner/category/product placeholders with exported image assets once added to `assets/images/`.

## Known UI Issues
- None identified statically. Visual runtime verification on device/emulator not yet performed in this session.
- `AppTheme` uses the default system font family because no serif font asset is currently configured in `pubspec.yaml`.
