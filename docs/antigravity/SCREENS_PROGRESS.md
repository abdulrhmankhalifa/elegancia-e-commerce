# Screens Progress

| Screen | Status | File Location | Reusable Widgets Used | Notes |
| --- | --- | --- | --- | --- |
| Splash Screen | Existing | `lib/features/splash/splash_screen.dart` | None | Displays `AppImages.appLogo` on `AppColors.primary` and navigates to `AppRouter.login` after 3s. |
| Login Screen | UI Implemented + Cubit Wired | `lib/features/auth/login/ui/view/login_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma login screenshot; wired to `LoginCubit` and `AppRouter.mainTabs`; Forget Password / Create Account links remain placeholders. |
| Create Account Screen | UI Implemented | `lib/features/auth/create_account/ui/view/create_account_screen.dart` | `CustomTextField`, `PrimaryButton`, `CreateAccountFooter` | Matches Figma Create Account screenshot; local password & confirm-password visibility toggles; UI-only (no API or navigation wiring). |

## Remaining UI Work
- Additional screens (e.g., Forgot Password, Home / Main Tabs) pending Figma screenshots.

## Known UI Issues
- None identified statically. Visual runtime verification on device/emulator not yet performed in this session.
- `AppTheme` uses the default system font family because no serif font asset is currently configured in `pubspec.yaml`.
