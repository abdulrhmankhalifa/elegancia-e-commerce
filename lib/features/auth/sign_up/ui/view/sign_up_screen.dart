import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../../core/assets/app_images.dart';
import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/constants/auth_constants.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/custom_text_field.dart';
import '../../../../common/widgets/primary_button.dart';
import '../../../../ecommerce/ui/main_tabs/main_tabs_screen.dart';
import '../../../common/widgets/create_account_footer.dart';
import '../view_model/sign_up_cubit.dart';
import '../view_model/sign_up_state.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final SignUpCubit signUpCubit = getIt();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;

    return BlocListener<SignUpCubit, SignUpState>(
      bloc: signUpCubit,
      listener: (context, state) {
        if (state.signUpState.isSuccess) {
          final userName = state.signUpState.data?.user?.name ?? '';
          log(userName);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  MainTabsScreen(userName: userName),
            ),
          );
        }
        if (state.signUpState.isError) {
          Fluttertoast.showToast(
            msg: state.signUpState.errorMessage ?? "Something went wrong",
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
              final logoWidth = (constraints.maxWidth * 0.56)
                  .clamp(170.0, 260.0)
                  .toDouble();
              final logoBottomGap = (constraints.maxHeight * 0.04)
                  .clamp(20.0, 36.0)
                  .toDouble();
              final footerTopGap = (constraints.maxHeight * 0.035)
                  .clamp(20.0, 32.0)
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
                          SizedBox(height: logoBottomGap),
                          CustomTextField(
                            label: AuthConstants.fullName,
                            controller: _fullNameController,
                            hintText: AuthConstants.mockFullName,
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.name],
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: AuthConstants.email,
                            controller: _emailController,
                            hintText: AuthConstants.mockRegisterEmail,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.email],
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: AuthConstants.password,
                            controller: _passwordController,
                            hintText: AuthConstants.mockPassword,
                            obscureText: !_isPasswordVisible,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.newPassword],
                            suffixIcon: _buildPasswordVisibilityIcon(
                              isVisible: _isPasswordVisible,
                              onPressed: _togglePasswordVisibility,
                            ),
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: AuthConstants.confirmPassword,
                            controller: _confirmPasswordController,
                            hintText: AuthConstants.mockPassword,
                            obscureText: !_isConfirmPasswordVisible,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.newPassword],
                            suffixIcon: _buildPasswordVisibilityIcon(
                              isVisible: _isConfirmPasswordVisible,
                              onPressed: _toggleConfirmPasswordVisibility,
                            ),
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: AuthConstants.phoneNumber,
                            controller: _phoneController,
                            hintText: AuthConstants.mockPhoneNumber,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [
                              AutofillHints.telephoneNumber,
                            ],
                            onFieldSubmitted: (_) =>
                                FocusScope.of(context).unfocus(),
                          ),
                          const SizedBox(height: 28),
                          BlocBuilder<SignUpCubit, SignUpState>(
                            bloc: signUpCubit,
                            builder: (context, state) {
                              return state.signUpState.isLoading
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
                                      label: AuthConstants.createAccount,
                                      onPressed: () {
                                        FocusScope.of(context).unfocus();
                                        signUpCubit.signUp(
                                          _emailController.text,
                                          _passwordController.text,
                                          _fullNameController.text,
                                          _phoneController.text,
                                          _confirmPasswordController.text,
                                        );
                                      },
                                    );
                            },
                          ),
                          SizedBox(height: footerTopGap),
                          CreateAccountFooter(
                            textTheme: textTheme,
                            mainText: AuthConstants.alreadyHaveAccount,
                            pressedText: AuthConstants.login,
                            onPressed: () {
                              Navigator.pop(context);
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

  Widget _buildPasswordVisibilityIcon({
    required bool isVisible,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: IconButton(
        onPressed: onPressed,
        icon: SvgPicture.asset(
          isVisible ? AppVectors.passwordOpenEye : AppVectors.passwordClosedEye,
          width: 19,
          height: 13,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
