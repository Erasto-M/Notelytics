import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:sizer/sizer.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';
import 'package:notelytics/ui/common/ui_helpers.dart';

import 'register_viewmodel.dart';

class RegisterView extends StackedView<RegisterViewModel> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    RegisterViewModel viewModel,
    Widget? child,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    AppColors.darkBackground,
                    AppColors.darkSurface,
                  ]
                : [
                    AppColors.lightBackground,
                    AppColors.lightSurface,
                  ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpaceMedium,

                Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark ? AppColors.darkHeading : AppColors.lightHeading,
                  ),
                ),
                verticalSpaceSmall,
                Text(
                  'Fill in your details to get started',
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                  ),
                ),
                verticalSpaceMedium,
                // Full Name field
                _buildInputField(
                  context: context,
                  label: 'Full Name',
                  hint: 'Enter your full name',
                  icon: Icons.person_outline,
                  isDark: isDark,
                  controller: viewModel.fullNameController,
                ),
                verticalSpaceMedium,
                // Email field
                _buildInputField(
                  context: context,
                  label: 'Email Address',
                  hint: 'Enter your email',
                  icon: Icons.email_outlined,
                  isDark: isDark,
                  keyboardType: TextInputType.emailAddress,
                  controller: viewModel.emailController,
                ),
                verticalSpaceMedium,
                // Password field
                _buildInputField(
                  context: context,
                  label: 'Password',
                  hint: 'Create a password',
                  icon: Icons.lock_outline,
                  isDark: isDark,
                  isPassword: true,
                  obscureText: viewModel.obscurePassword,
                  onTogglePassword: viewModel.togglePasswordVisibility,
                  controller: viewModel.passwordController,
                ),
                verticalSpaceMedium,
                // Confirm Password field
                _buildInputField(
                  context: context,
                  label: 'Confirm Password',
                  hint: 'Confirm your password',
                  icon: Icons.lock_outline,
                  isDark: isDark,
                  isPassword: true,
                  obscureText: viewModel.obscureConfirmPassword,
                  onTogglePassword: viewModel.toggleConfirmPasswordVisibility,
                  controller: viewModel.confirmPasswordController,
                ),
                verticalSpaceMedium,
                // Terms and conditions
                Row(
                  children: [
                    GestureDetector(
                      onTap: viewModel.toggleTermsAccepted,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: viewModel.termsAccepted
                              ? AppColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: viewModel.termsAccepted
                                ? AppColors.primary
                                : (isDark
                                    ? AppColors.darkDivider
                                    : AppColors.lightDivider),
                            width: 2,
                          ),
                        ),
                        child: viewModel.termsAccepted
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? AppColors.darkBody
                                : AppColors.lightBody,
                          ),
                          children: const [
                            TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 3.h,
                ),
                // Sign up button
                _buildPrimaryButton(
                  context: context,
                  label: 'Create Account',
                  onPressed: () => viewModel.createUser(),
                  isDark: isDark,
                  busy: viewModel.status == Status.busy,
                ),
                SizedBox(
                  height: 2.5.h,
                ),
                // Divider with text
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      child: Text(
                        'Or sign up with',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark
                              ? AppColors.darkFaded
                              : AppColors.lightFaded,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 3.h,
                ),
                // Social signup buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialButton(
                      icon: Icons.g_mobiledata_rounded,
                      isDark: isDark,
                      onPressed: () {},
                    ),
                    horizontalSpaceMedium,
                    _buildSocialButton(
                      icon: Icons.apple,
                      isDark: isDark,
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(
                  height: 4.h,
                ),
                // Sign in prompt
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: TextStyle(
                          fontSize: 14,
                          color:
                              isDark ? AppColors.darkBody : AppColors.lightBody,
                        ),
                      ),
                      GestureDetector(
                        onTap: viewModel.navigateToLogin,
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                verticalSpaceLarge,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required BuildContext context,
    required String label,
    required String hint,
    required IconData icon,
    required bool isDark,
    TextEditingController? controller,
    bool isPassword = false,
    bool obscureText = true,
    VoidCallback? onTogglePassword,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkBody : AppColors.lightBody,
          ),
        ),
        verticalSpaceSmall,
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface2 : AppColors.lightSurface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              width: 1,
            ),
          ),
          child: TextField(
            obscureText: isPassword ? obscureText : false,
            keyboardType: keyboardType,
            controller: controller ?? TextEditingController(),
            style: TextStyle(
              fontSize: 16,
              color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontSize: 16,
                color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
              ),
              prefixIcon: Icon(
                icon,
                color: isDark
                    ? AppColors.darkInactiveIcon
                    : AppColors.lightInactiveIcon,
                size: 22,
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(
                        obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: isDark
                            ? AppColors.darkInactiveIcon
                            : AppColors.lightInactiveIcon,
                        size: 22,
                      ),
                      onPressed: onTogglePassword,
                    )
                  : null,
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrimaryButton({
    required BuildContext context,
    required String label,
    required VoidCallback onPressed,
    required bool isDark,
    bool busy = false,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: busy
            ? const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required bool isDark,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightSurface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          width: 1,
        ),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 32,
          color: isDark ? AppColors.darkBody : AppColors.lightBody,
        ),
      ),
    );
  }

  @override
  RegisterViewModel viewModelBuilder(BuildContext context) =>
      RegisterViewModel();
}
