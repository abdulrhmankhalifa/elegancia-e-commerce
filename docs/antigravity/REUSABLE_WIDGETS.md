# Reusable Widgets

## 1. `CustomTextField`
- **File Location:** `lib/features/common/widgets/custom_text_field.dart`
- **Purpose:** Labeled `TextFormField` styled with `AppColors.inputFill`, `14`px rounded corners, borderless resting state, focus/error borders, and `AppTheme.lightTheme.textTheme` typography.
- **Important Parameters:**
  - `label` (`String?`): Optional bold label rendered above the field.
  - `controller` (`TextEditingController?`)
  - `hintText` (`String?`)
  - `obscureText` (`bool`, default `false`)
  - `keyboardType` (`TextInputType?`)
  - `textInputAction` (`TextInputAction?`)
  - `suffixIcon` (`Widget?`)
  - `prefixIcon` (`Widget?`)
  - `validator` (`String? Function(String?)?`)
  - `onChanged` (`ValueChanged<String>?`)
  - `onFieldSubmitted` (`ValueChanged<String>?`)
  - `autofillHints` (`Iterable<String>?`)
  - `enabled` (`bool`, default `true`)
  - `maxLines` (`int`, default `1`)
- **Used In:**
  - `lib/features/auth/login/ui/view/login_screen.dart` (Email and Password fields)
  - `lib/features/auth/create_account/ui/view/create_account_screen.dart` (Full Name, Email, Password, Confirm Password, Phone Number fields)

## 2. `PrimaryButton`
- **File Location:** `lib/features/common/widgets/primary_button.dart`
- **Purpose:** Full-width rounded primary action button with espresso brown background (`AppColors.onPrimary`), white text, and optional loading spinner state.
- **Important Parameters:**
  - `label` (`String`, required)
  - `onPressed` (`VoidCallback?`, required)
  - `isLoading` (`bool`, default `false`)
  - `backgroundColor` (`Color`, default `AppColors.onPrimary`)
  - `foregroundColor` (`Color`, default `AppColors.white`)
  - `minHeight` (`double`, default `52`)
  - `borderRadius` (`double`, default `14`)
  - `trailingIcon` (`IconData?`, optional)
- **Used In:**
  - `lib/features/auth/login/ui/view/login_screen.dart` (Login button)
  - `lib/features/auth/create_account/ui/view/create_account_screen.dart` (Create Account button)
  - `lib/features/ecommerce/ui/products/product_details_screen.dart` (Continue Shopping button)

## 3. `CreateAccountFooter`
- **File Location:** `lib/features/auth/common/widgets/create_account_footer.dart`
- **Purpose:** Centered auth footer prompt with a trailing underlined action link (`Wrap` layout to prevent overflow on narrow screens or large text scales).
- **Important Parameters:**
  - `textTheme` (`TextTheme`, required)
  - `mainText` (`String`, required)
  - `pressedText` (`String`, required)
  - `onPressed` (`VoidCallback?`, optional)
- **Used In:**
  - `lib/features/auth/login/ui/view/login_screen.dart`
  - `lib/features/auth/create_account/ui/view/create_account_screen.dart`

## 4. `AppSearchBar`
- **File Location:** `lib/features/ecommerce/ui/common/widgets/app_search_bar.dart`
- **Purpose:** Outlined warm-tinted search bar with `AppVectors.search` icon and Elegancia typography/border styling.
- **Important Parameters:**
  - `hintText` (`String`, required)
  - `controller` (`TextEditingController?`)
  - `onChanged` (`ValueChanged<String>?`)
  - `onSubmitted` (`ValueChanged<String>?`)
  - `onTap` (`VoidCallback?`)
  - `readOnly` (`bool`, default `false`)
- **Used In:**
  - `lib/features/ecommerce/ui/tabs/home/ui/view/home_screen.dart`
  - `lib/features/ecommerce/ui/tabs/categories/ui/view/categories_screen.dart`

## 5. `CategoryCard`
- **File Location:** `lib/features/ecommerce/ui/common/widgets/category_card.dart`
- **Purpose:** Portrait category card (`0.78` aspect ratio) with rounded corners, `Image.network` support (or `AppVectors.clotheHanger` placeholder when `imageAsset` is `null`), and centered category label.
- **Important Parameters:**
  - `title` (`String`, required)
  - `width` (`double`, required)
  - `imageAsset` (`String?`)
  - `onTap` (`VoidCallback?`)
- **Used In:**
  - `lib/features/ecommerce/ui/tabs/home/ui/view/home_screen.dart`
  - `lib/features/ecommerce/ui/tabs/categories/ui/view/categories_screen.dart`
  - `lib/features/ecommerce/ui/tabs/categories/ui/view/sub_category_screen.dart`

## 6. `ProductCard`
- **File Location:** `lib/features/ecommerce/ui/common/widgets/product_card.dart`
- **Purpose:** Bordered product card with `0.95` aspect-ratio image area (or `AppVectors.shoppingBag` placeholder), top-left cart toggle icon, top-right favorite toggle icon, title, subtitle, current/strikethrough price, and star rating.
- **Important Parameters:**
  - `title` (`String`, required)
  - `subtitle` (`String`, required)
  - `price` (`int`, required)
  - `rating` (`double`, required)
  - `oldPrice` (`int?`)
  - `imageAsset` (`String?`)
  - `isFavorite` (`bool`, default `false`)
  - `isInCart` (`bool`, default `false`)
  - `onTap` (`VoidCallback?`)
  - `onFavoriteTap` (`VoidCallback?`)
  - `onCartTap` (`VoidCallback?`)
- **Used In:**
  - `lib/features/ecommerce/ui/tabs/home/ui/view/home_screen.dart`
