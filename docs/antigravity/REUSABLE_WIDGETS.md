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
- **Used In:**
  - `lib/features/auth/login/ui/view/login_screen.dart` (Login button)
  - `lib/features/auth/create_account/ui/view/create_account_screen.dart` (Create Account button)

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
