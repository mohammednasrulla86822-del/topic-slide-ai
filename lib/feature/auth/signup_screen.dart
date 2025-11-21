import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:topic_slide_ai/feature/common/custom_snackbar.dart' show CustomSnackbar;
import 'package:topic_slide_ai/feature/widgets/custom_text_field.dart';
import 'package:topic_slide_ai/feature/widgets/logo_header.dart';
import 'package:topic_slide_ai/feature/widgets/primary_button.dart';
import 'package:topic_slide_ai/routes/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../../config/theme/app_colors.dart';
import '../../routes/nav_manager.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Future<void> _handleSignup(AuthProvider authProvider) async {
    if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      CustomSnackbar.show(context, 'Passwords do not match', error: true);
      return;
    }
    final res = await authProvider.providerSignup(
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    if (res) {
      CustomSnackbar.show(context, 'Account created. Logging in...');
      await Future.delayed(Duration(milliseconds: 700));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        NavManager.pushAndReplace(routeName: '/home');
      });
    } else {
      CustomSnackbar.show(
        context, authProvider.error ?? 'Signup failed', error: true,
      );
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
  void dispose() {


    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => NavManager.pop(),
        ),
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
                    'Create your Account',
                    style: Theme
                        .of(context)
                        .textTheme
                        .headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32),
                  CustomTextField(
                    controller: nameController,
                    label: 'Full Name',
                  ),
                  SizedBox(height: 18),
                  CustomTextField(
                    controller: emailController,
                    label: 'Email',
                  ),
                  SizedBox(height: 18),
                  CustomTextField(
                    controller: phoneController,
                    label: 'Phone Number',
                  ),
                  SizedBox(height: 18),
                  CustomTextField(
                    controller: passwordController,
                    label: 'Password',
                    obscureText: true,
                    enableToggle: true,
                  ),
                  SizedBox(height: 18),
                  CustomTextField(
                    controller: confirmPasswordController,
                    label: 'Confirm Password',
                    obscureText: true,
                    enableToggle: true,
                  ),
                  SizedBox(height: 32),
                  PrimaryButton(
                    onPressed: authProvider.isLoading ? null : () =>
                        _handleSignup(authProvider),
                    text: 'Sign up',
                    loading: authProvider.isLoading,
                  ),
                  SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1,
                          color: AppColors.divider,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text(
                          "Or sign up with",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 1,
                          color: AppColors.divider,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  _buildSocialAuthRow(),
                  SizedBox(height: 32),
                  Center(
                    child: TextButton(
                      onPressed: () =>
                          NavManager.pushAndReplace(routeName: AppRoutes.login),
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: 'Login',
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
