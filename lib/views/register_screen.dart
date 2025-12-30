import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/register_viewmodel.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';
import 'home_screen.dart';
import '../core/utils/form_validator.dart';
import '../core/utils/language_switcher.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          LanguageSwitcher(),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                // Logo/Heading
                Center(
                  child: Text(
                    AppConstants.en['app_name']!,
                    style: AppTheme.titleStyle.copyWith(
                      fontSize: 32,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  AppConstants.en['create_account']!,
                  textAlign: TextAlign.center,
                  style: AppTheme.headingStyle.copyWith(fontSize: 24),
                ),
                SizedBox(height: 8),
                Text(
                  AppConstants.en['enter_details']!,
                  textAlign: TextAlign.center,
                  style: AppTheme.bodyStyle.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                ),
                SizedBox(height: 40),

                // Registration Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Name Field
                      TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.name,
                        decoration: AppTheme.inputDecoration(
                          hintText: AppConstants.en['name'],
                          prefixIcon: Icon(Icons.person_outline, color: AppTheme.textSecondaryColor),
                        ),
                        validator: (value) {
                          return FormValidator.validateName(value);
                        },
                      ),
                      SizedBox(height: 16),

                      // Email Field
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: AppTheme.inputDecoration(
                          hintText: AppConstants.en['email'],
                          prefixIcon: Icon(Icons.email_outlined, color: AppTheme.textSecondaryColor),
                        ),
                        validator: (value) {
                          return FormValidator.validateEmail(value);
                        },
                      ),
                      SizedBox(height: 16),

                      // Phone Field
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: AppTheme.inputDecoration(
                          hintText: AppConstants.en['phone'],
                          prefixIcon: Icon(Icons.phone_outlined, color: AppTheme.textSecondaryColor),
                        ),
                        validator: (value) {
                          return FormValidator.validatePhone(value);
                        },
                      ),
                      SizedBox(height: 16),

                      // Password Field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: AppTheme.inputDecoration(
                          hintText: AppConstants.en['password'],
                          prefixIcon: Icon(Icons.lock_outline, color: AppTheme.textSecondaryColor),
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
                          return FormValidator.validatePassword(value);
                        },
                      ),
                      SizedBox(height: 16),

                      // Confirm Password Field
                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: _obscureConfirmPassword,
                        decoration: AppTheme.inputDecoration(
                          hintText: AppConstants.en['confirm_password'],
                          prefixIcon: Icon(Icons.lock_outline, color: AppTheme.textSecondaryColor),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppTheme.textSecondaryColor,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword = !_obscureConfirmPassword;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          return FormValidator.validateConfirmPassword(value, _passwordController.text);
                        },
                      ),
                      SizedBox(height: 24),

                      // Register Button
                      Consumer<RegisterViewModel>(
                        builder: (context, viewModel, child) {
                          return SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: viewModel.isLoading
                                  ? null
                                  : () => _performRegister(viewModel),
                              child: viewModel.isLoading
                                  ? CircularProgressIndicator(color: Colors.white)
                                  : Text(
                                      AppConstants.en['register']!,
                                      style: AppTheme.buttonStyle,
                                    ),
                            ),
                          );
                        },
                      ),

                      // Error Message
                      Consumer<RegisterViewModel>(
                        builder: (context, viewModel, child) {
                          if (viewModel.errorMessage != null) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Text(
                                viewModel.errorMessage!,
                                style: TextStyle(color: AppTheme.errorColor),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          return SizedBox.shrink();
                        },
                      ),

                      SizedBox(height: 24),

                      // Sign In Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(AppConstants.en['already_have_account']!),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              AppConstants.en['sign_in_here']!,
                              style: AppTheme.linkStyle,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _performRegister(RegisterViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      bool success = await viewModel.register(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
        _phoneController.text.trim(),
      );

      if (success) {
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppConstants.en['register_success']!),
            backgroundColor: AppTheme.successColor,
          ),
        );

        // Navigate to home screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      }
    }
  }
}