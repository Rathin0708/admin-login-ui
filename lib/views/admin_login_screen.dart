import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';
import 'admin_register_screen.dart';
import '../core/utils/language_switcher.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({Key? key}) : super(key: key);

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          LanguageSwitcher(),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppTheme.primaryDarkColor, // Dark green background
        ),
        child: Center(
          child: Container(
            width: 900,
            height: 600,
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(AppTheme.largeBorderRadius),
              boxShadow: AppTheme.standardShadow,
            ),
            child: Row(
              children: [
                // Left Form Section
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.all(40),
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Welcome Back',
                              style: AppTheme.headingStyle,
                            ),
                            SizedBox(height: AppTheme.smallSpacing),
                            Text(
                              'Sign in to manage hospital operations, staff scheduling, and leave oversight with enhanced security.',
                              style: AppTheme.bodyStyle.copyWith(
                                color: AppTheme.textSecondaryColor,
                              ),
                            ),
                            SizedBox(height: 32),
                            
                            // Employee ID / Email Input
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: AppTheme.inputDecoration(
                                hintText: 'Enter your registered employee ID or email',
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color: AppTheme.textSecondaryColor,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppConstants.emailRequired;
                                }
                                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                                  return AppConstants.emailInvalid;
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),
                            
                            // Password Input
                            Consumer<LoginViewModel>(
                              builder: (context, viewModel, child) {
                                return TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  decoration: AppTheme.inputDecoration(
                                    hintText: 'Enter your password',
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: AppTheme.textSecondaryColor,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword 
                                            ? Icons.visibility_outlined 
                                            : Icons.visibility_off_outlined,
                                        color: AppTheme.textSecondaryColor,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppConstants.passwordRequired;
                                    }
                                    if (value.length < 6) {
                                      return AppConstants.passwordTooShort;
                                    }
                                    return null;
                                  },
                                );
                              },
                            ),
                            SizedBox(height: 8),
                            
                            // Forgot Password
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  // Navigate to forgot password screen
                                },
                                style: AppTheme.textButtonStyle,
                                child: Text(
                                  AppConstants.en['forgot_password'] ?? 'Forgot Password?',
                                  style: AppTheme.linkStyle,
                                ),
                              ),
                            ),
                            SizedBox(height: 24),
                            
                            // Login Button
                            Consumer<LoginViewModel>(
                              builder: (context, viewModel, child) {
                                return Container(
                                  height: 50,
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: viewModel.isLoading 
                                        ? null 
                                        : () => _performLogin(viewModel),
                                    style: AppTheme.primaryButtonStyle,
                                    child: viewModel.isLoading
                                        ? CircularProgressIndicator(color: Colors.white)
                                        : Text(
                                            AppConstants.en['login'] ?? 'Login',
                                            style: AppTheme.buttonStyle,
                                          ),
                                  ),
                                );
                              },
                            ),
                            
                            // Error Message
                            Consumer<LoginViewModel>(
                              builder: (context, viewModel, child) {
                                if (viewModel.errorMessage != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 16),
                                    child: Text(
                                      viewModel.errorMessage!,
                                      style: AppTheme.errorTextStyle,
                                      textAlign: TextAlign.center,
                                    ),
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),
                            
                            SizedBox(height: 24),
                            
                            // Sign Up Link
                            Align(
                              alignment: Alignment.center,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AdminRegisterScreen(),
                                    ),
                                  );
                                },
                                style: AppTheme.textButtonStyle,
                                child: Text(
                                  '${AppConstants.en['dont_have_account'] ?? 'Don\'t have an account?'} ${AppConstants.en['sign_up_here'] ?? 'Sign up here'}',
                                  style: AppTheme.linkStyle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Right Visual Section
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.inputFillColor,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(AppTheme.largeBorderRadius),
                        bottomRight: Radius.circular(AppTheme.largeBorderRadius),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            // Image container
                            Container(
                              width: 600,
                              height: 600,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/intro.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[200],
                                      child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey[400]),
                                    );
                                  },
                                ),
                              ),
                            ),
                            // Gradient overlay
                            Container(
                              width: 300,
                              height: 300,

                            ),
                            // Text content
                            Positioned(
                              bottom: 200,
                              left: 20,
                              right: 20,
                              child: Column(
                                children: [
                                  Text(
                                    'Healthcare Management System',
                                    textAlign: TextAlign.center,
                                    style: AppTheme.subtitleStyle,
                                  ),
                                  SizedBox(height: AppTheme.standardSpacing),
                                  Text(
                                    'Securely manage hospital operations, staff scheduling, and leave oversight with our enterprise-grade admin platform.',
                                    textAlign: TextAlign.center,
                                    style: AppTheme.bodySmallStyle.copyWith(
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _performLogin(LoginViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      bool success = await viewModel.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
      
      if (success) {
        // Navigate to home screen or dashboard
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login successful'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }
}