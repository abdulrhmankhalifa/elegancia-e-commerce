import 'package:elegancia/features/auth/common/widgets/create_account_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../../core/assets/app_images.dart';
import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/constants/auth_constants.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/routes/app_router.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/custom_text_field.dart';
import '../../../../common/widgets/primary_button.dart';
import '../../../../ecommerce/ui/main_tabs/main_tabs_screen.dart';
import '../view_model/login_cubit.dart';
import '../view_model/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  final LoginCubit loginCubit = getIt();

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;

    return BlocListener<LoginCubit, LoginState>(
      bloc: loginCubit,
      listener: (context, state) {
        if (state.loginState.isSuccess) {
          final userName = state.loginState.data?.user?.name ?? '';
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  MainTabsScreen(userName: userName),
            ),
          );
        }
        if (state.loginState.isError) {
          Fluttertoast.showToast(
            msg: state.loginState.errorMessage ?? "Something went wrong",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: AppColors.onPrimary,
            textColor: AppColors.primary,
            fontSize: 16.0,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding = (constraints.maxWidth * 0.08)
                  .clamp(20.0, 40.0)
                  .toDouble();
              const verticalPadding = 24.0;
              final logoWidth = (constraints.maxWidth * 0.61)
                  .clamp(180.0, 280.0)
                  .toDouble();
              final topGap = (constraints.maxHeight * 0.065)
                  .clamp(28.0, 56.0)
                  .toDouble();
              final sectionGap = (constraints.maxHeight * 0.045)
                  .clamp(24.0, 40.0)
                  .toDouble();
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - verticalPadding * 2)
                        .clamp(0.0, double.infinity)
                        .toDouble(),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Image.asset(
                              AppImages.appWordLogo,
                              width: logoWidth,
                              fit: BoxFit.contain,
                            ),
                          ),
                          SizedBox(height: topGap),
                          _buildWelcomeTitle(textTheme),
                          SizedBox(height: sectionGap),
                          CustomTextField(
                            label: AuthConstants.email,
                            controller: _emailController,
                            hintText: AuthConstants.mockEmail,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.email],
                          ),
                          const SizedBox(height: 20),
                          CustomTextField(
                            label: AuthConstants.password,
                            controller: _passwordController,
                            hintText: AuthConstants.mockPassword,
                            obscureText: !_isPasswordVisible,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.password],
                            onFieldSubmitted: (_) =>
                                FocusScope.of(context).unfocus(),
                            suffixIcon: Padding(
                              padding: const EdgeInsetsDirectional.only(end: 6),
                              child: IconButton(
                                onPressed: _togglePasswordVisibility,
                                icon: SvgPicture.asset(
                                  _isPasswordVisible
                                      ? AppVectors.passwordOpenEye
                                      : AppVectors.passwordClosedEye,
                                  width: 19,
                                  height: 13,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(6),
                              onTap: () {},
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                  vertical: 4,
                                ),
                                child: Text(
                                  AuthConstants.forgetPassword,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          BlocBuilder<LoginCubit, LoginState>(
                            bloc: loginCubit,
                            builder: (context, state) {
                              return state.loginState.isLoading
                                  ? Align(
                                      alignment: Alignment.center,
                                      child: SizedBox(
                                        height: 24,
                                        width: 24,
                                        child: CircularProgressIndicator(
                                          color: AppColors.onPrimary,
                                          strokeWidth: 2.5,
                                        ),
                                      ),
                                    )
                                  : PrimaryButton(
                                      label: AuthConstants.login,
                                      onPressed: () {
                                        FocusScope.of(context).unfocus();
                                        loginCubit.login(
                                          _emailController.text,
                                          _passwordController.text,
                                        );
                                      },
                                    );
                            },
                          ),
                          SizedBox(height: sectionGap),
                          CreateAccountFooter(
                            textTheme: textTheme,
                            mainText: AuthConstants.dontHaveAccount,
                            pressedText: AuthConstants.createAccount,
                            onPressed: () {
                              Navigator.push(context, AppRouter.signup);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeTitle(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AuthConstants.welcomeTitle, style: textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(AuthConstants.welcomeSubtitle, style: textTheme.displaySmall),
      ],
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
