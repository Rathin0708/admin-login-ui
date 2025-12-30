import '../core/utils/language_switcher.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/form_validator.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmNewPasswordController = TextEditingController();
  
  bool _obscureNewPassword = true;
  bool _obscureConfirmNewPassword = true;
  int _currentStep = 0; // 0: Enter email, 1: Verify OTP, 2: Reset password
  bool _isOtpSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppTheme.textColor),
          onPressed: () {
            if (_currentStep > 0) {
              setState(() {
                _currentStep--;
              });
            } else {
              Navigator.pop(context);
            }
          },
        ),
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
                SizedBox(height: 20),
                Text(
                  AppConstants.en['forgot_password']!,
                  style: AppTheme.titleStyle,
                ),
                SizedBox(height: 8),
                if (_currentStep == 0)
                  Text(
                    AppConstants.en['enter_details']!,
                    style: AppTheme.bodyStyle.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  )
                else if (_currentStep == 1)
                  Text(
                    AppConstants.en['enter_email_otp']!,
                    style: AppTheme.bodyStyle.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  )
                else
                  Text(
                    AppConstants.en['reset_password']!,
                    style: AppTheme.bodyStyle.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                SizedBox(height: 40),
                
                // Progress indicator
                Stepper(
                  currentStep: _currentStep,
                  controlsBuilder: (context, details) {
                    return Container(); // Hide default buttons
                  },
                  steps: [
                    Step(
                      title: Text(AppConstants.en['email']!),
                      isActive: _currentStep >= 0,
                      state: _currentStep > 0 ? StepState.complete : StepState.indexed,
                      content: Container(),
                    ),
                    Step(
                      title: Text(AppConstants.en['verify_otp']!),
                      isActive: _currentStep >= 1,
                      state: _currentStep > 1 ? StepState.complete : StepState.indexed,
                      content: Container(),
                    ),
                    Step(
                      title: Text(AppConstants.en['reset_password']!),
                      isActive: _currentStep >= 2,
                      state: StepState.indexed,
                      content: Container(),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                
                // Content based on current step
                _buildStepContent(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildEmailStep();
      case 1:
        return _buildOTPStep();
      case 2:
        return _buildResetPasswordStep();
      default:
        return _buildEmailStep();
    }
  }

  Widget _buildEmailStep() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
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
          SizedBox(height: 24),
          
          // Send OTP Button
          Consumer<LoginViewModel>(
            builder: (context, viewModel, child) {
              return SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: viewModel.isLoading 
                      ? null 
                      : () => _sendOTP(viewModel),
                  child: viewModel.isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          AppConstants.en['send_otp']!,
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
                    style: TextStyle(color: AppTheme.errorColor),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),
          
          SizedBox(height: 16),
          
          // Back to Login
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              AppConstants.en['back_to_login']!,
              style: AppTheme.linkStyle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOTPStep() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Email Field (read-only)
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            enabled: false, // Make it read-only
            decoration: AppTheme.inputDecoration(
              hintText: AppConstants.en['email'],
              prefixIcon: Icon(Icons.email_outlined, color: AppTheme.textSecondaryColor),
            ),
          ),
          SizedBox(height: 16),
          
          // OTP Field
          TextFormField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: AppTheme.inputDecoration(
              hintText: AppConstants.en['verify_otp'],
              prefixIcon: Icon(Icons.lock_outlined, color: AppTheme.textSecondaryColor),
            ),
            validator: (value) {
              return FormValidator.validateOTP(value);
            },
          ),
          SizedBox(height: 8),
          
          // Resend OTP
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                // Resend OTP logic
                context.read<LoginViewModel>().clearError();
              },
              child: Text(
                AppConstants.en['resend_otp']!,
                style: AppTheme.linkStyle,
              ),
            ),
          ),
          SizedBox(height: 24),
          
          // Verify OTP Button
          Consumer<LoginViewModel>(
            builder: (context, viewModel, child) {
              return SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: viewModel.isLoading 
                      ? null 
                      : () => _verifyOTP(viewModel),
                  child: viewModel.isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          AppConstants.en['verify_otp']!,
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
                    style: TextStyle(color: AppTheme.errorColor),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildResetPasswordStep() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // New Password Field
          TextFormField(
            controller: _newPasswordController,
            obscureText: _obscureNewPassword,
            decoration: AppTheme.inputDecoration(
              hintText: AppConstants.en['new_password'],
              prefixIcon: Icon(Icons.lock_outline, color: AppTheme.textSecondaryColor),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureNewPassword 
                      ? Icons.visibility_outlined 
                      : Icons.visibility_off_outlined,
                  color: AppTheme.textSecondaryColor,
                ),
                onPressed: () {
                  setState(() {
                    _obscureNewPassword = !_obscureNewPassword;
                  });
                },
              ),
            ),
            validator: (value) {
              return FormValidator.validatePassword(value);
            },
          ),
          SizedBox(height: 16),
          
          // Confirm New Password Field
          TextFormField(
            controller: _confirmNewPasswordController,
            obscureText: _obscureConfirmNewPassword,
            decoration: AppTheme.inputDecoration(
              hintText: AppConstants.en['confirm_password'],
              prefixIcon: Icon(Icons.lock_outline, color: AppTheme.textSecondaryColor),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmNewPassword 
                      ? Icons.visibility_outlined 
                      : Icons.visibility_off_outlined,
                  color: AppTheme.textSecondaryColor,
                ),
                onPressed: () {
                  setState(() {
                    _obscureConfirmNewPassword = !_obscureConfirmNewPassword;
                  });
                },
              ),
            ),
            validator: (value) {
              return FormValidator.validateConfirmPassword(value, _newPasswordController.text);
            },
          ),
          SizedBox(height: 24),
          
          // Reset Password Button
          Consumer<LoginViewModel>(
            builder: (context, viewModel, child) {
              return SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: viewModel.isLoading 
                      ? null 
                      : () => _resetPassword(viewModel),
                  child: viewModel.isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          AppConstants.en['reset_password']!,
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
                    style: TextStyle(color: AppTheme.errorColor),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Future<void> _sendOTP(LoginViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      bool success = await viewModel.sendForgotPasswordOTP(_emailController.text.trim());
      
      if (success) {
        setState(() {
          _isOtpSent = true;
          _currentStep = 1;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppConstants.en['otp_sent']!),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    }
  }

  Future<void> _verifyOTP(LoginViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      bool success = await viewModel.verifyGmailOTP(_emailController.text.trim(), _otpController.text.trim());
      
      if (success) {
        setState(() {
          _currentStep = 2;
        });
      }
    }
  }

  Future<void> _resetPassword(LoginViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      bool success = await viewModel.verifyOTPAndResetPassword(
        _emailController.text.trim(),
        _otpController.text.trim(),
        _newPasswordController.text,
      );
      
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppConstants.en['password_reset_success']!),
            backgroundColor: AppTheme.successColor,
          ),
        );
        
        // // Navigate back to login screen
        // Navigator.pushAndRemoveUntil(
        //   context,
        //   MaterialPageRoute(builder: (context) => LoginScreen()),
        //   (route) => false,
        // );
      }
    }
  }
}