import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:topic_slide_ai/feature/common/custom_snackbar.dart';
import 'package:topic_slide_ai/feature/widgets/custom_text_field.dart';
import 'package:topic_slide_ai/feature/widgets/logo_header.dart';
import 'package:topic_slide_ai/feature/widgets/primary_button.dart';
import 'package:topic_slide_ai/routes/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../config/theme/app_colors.dart';
import '../../routes/nav_manager.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> _handleLogin(AuthProvider authProvider) async {
    final res = await authProvider.providerLogin(
        emailController.text.trim(), passwordController.text.trim());
    if (res) {
      CustomSnackbar.show(context, 'Logged in successfully!');
      await Future.delayed(Duration(milliseconds: 700));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        NavManager.pushAndReplace(routeName: '/home');
      });
    } else {
      CustomSnackbar.show(
          context, authProvider.error ?? 'Login failed', error: true);
    }
  }

  Widget _buildSocialAuthRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialIcon(Icons.g_mobiledata, color: AppColors.google),
        SizedBox(width: 16),
        _socialIcon(Icons.facebook, color: AppColors.facebook),
        SizedBox(width: 16),
        _socialIcon(Icons.flutter_dash, color: AppColors.twitter),
      ],
    );
  }

  Widget _socialIcon(IconData icon, {Color? color}) =>
      InkWell(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: Offset(0, 2),
              )
            ],
          ),
          width: 54,
          height: 54,
          child: Icon(icon, color: color ?? Colors.grey, size: 32),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 430),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const LogoHeader(size: 36),
                  SizedBox(height: 32),
                  Text(
                    'Login to your Account',
                    style: Theme
                        .of(context)
                        .textTheme
                        .headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32),
                  CustomTextField(
                    controller: emailController,
                    label: 'Email',
                  ),
                  SizedBox(height: 18),
                  CustomTextField(
                    controller: passwordController,
                    label: 'Password',
                    obscureText: true,
                    enableToggle: true,
                  ),
                  SizedBox(height: 32),
                  PrimaryButton(
                    onPressed: authProvider.isLoading ? null : () =>
                        _handleLogin(authProvider),
                    text: 'Sign in',
                    loading: authProvider.isLoading,
                  ),
                  SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 1, color: AppColors.divider),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text(
                          "Or sign in with",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 1, color: AppColors.divider),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  _buildSocialAuthRow(),
                  SizedBox(height: 32),
                  Center(
                    child: TextButton(
                      onPressed: () =>
                          NavManager.pushAndReplace(routeName: AppRoutes.signup),
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign up',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ], // this closes the column children
              ),
            ),
          ),
        ),
      ),
    );
  }
}
