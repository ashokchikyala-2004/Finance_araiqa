import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth/login_controller.dart';
import '../../theme/app_theme.dart';

class LoginPageView extends GetView<LoginController> {
  const LoginPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _brandHeader(theme),
                    const SizedBox(height: 22),
                    _financeBanner(theme),
                    const SizedBox(height: 22),
                    _loginCard(theme),
                  ],
                ),
              ),
            ),
            _signInFooter(theme),
          ],
        ),
      ),
    );
  }

  Widget _brandHeader(CustomTheme theme) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: theme.secondaryColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(Icons.grid_view_rounded, color: theme.textWhiteLight),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Araiqa Finance',
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'scalewala  •  Main Workspace',
                style: TextStyle(
                  color: theme.textLightGray,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: theme.secondaryColor.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Text(
            '● FY 2026',
            style: TextStyle(
              color: theme.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _financeBanner(CustomTheme theme) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.bgLightBlueLight,
        border: Border.all(
          color: theme.secondaryColor.withValues(alpha: 0.35),
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 2.1,
            child: Image.asset(
              'assets/app_icon/login.png',
              fit: BoxFit.cover,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: theme.borderLightGray),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'General Ledger & Treasury Portal',
                    style: TextStyle(
                      color: theme.textLightBlue,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text(
                  'v4.2',
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _loginCard(CustomTheme theme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(
          color: theme.secondaryColor.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: theme.primaryColor.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Welcome back',
            style: TextStyle(
              color: theme.textDefault,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sign in to access ledgers, vouchers, and approvals.',
            style: TextStyle(
              color: theme.textLightBlue,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Username',
            style: TextStyle(
              color: theme.textDefault,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: controller.usernameController,
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(color: theme.textDefault),
            decoration: _fieldDecoration(
              theme,
              hintText: 'Enter your username',
              prefixIcon: Icons.person_outline,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Password',
                style: TextStyle(
                  color: theme.textDefault,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: theme.primaryColor,
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Forgot Password?'),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Obx(
            () => TextField(
              controller: controller.passwordController,
              obscureText: !controller.isPasswordVisible.value,
              style: TextStyle(color: theme.textDefault),
              decoration: _fieldDecoration(
                theme,
                hintText: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                suffixIcon: IconButton(
                  onPressed: controller.togglePasswordVisibility,
                  color: theme.textLightBlue,
                  icon: Icon(
                    controller.isPasswordVisible.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ),
            ),
          ),
          Obx(
            () => controller.errorMessage.value.isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      controller.errorMessage.value,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 13,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          Divider(color: theme.borderLightGray),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.verified_user_outlined, color: theme.textGreen),
              const SizedBox(width: 8),
              Text(
                'Audit-Ready Encryption',
                style: TextStyle(
                  color: theme.textGreen,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                'SOC2  •  ISO',
                style: TextStyle(
                  color: theme.textLightGray,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration(
    CustomTheme theme, {
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: theme.textLightGray),
      prefixIcon: Icon(prefixIcon, color: theme.textLightBlue),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.bgLightBlueLight,
      contentPadding: const EdgeInsets.symmetric(vertical: 17),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: theme.borderLightGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: theme.primaryColor, width: 1.4),
      ),
    );
  }

  Widget _signInFooter(CustomTheme theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(color: theme.borderLightGray),
        ),
      ),
      child: Obx(
        () => ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.login,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            foregroundColor: theme.textWhiteLight,
            disabledBackgroundColor: theme.primaryColor.withValues(alpha: 0.65),
            minimumSize: const Size.fromHeight(60),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            elevation: 3,
            shape: const StadiumBorder(),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  controller.isLoading.value
                      ? 'Signing in...'
                      : 'Sign In to Finance',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              if (controller.isLoading.value)
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              else
                CircleAvatar(
                  radius: 21,
                  backgroundColor: theme.secondaryColor,
                  child: Icon(
                    Icons.arrow_forward,
                    color: theme.textWhiteLight,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
