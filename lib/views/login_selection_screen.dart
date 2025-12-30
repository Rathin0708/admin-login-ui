import 'package:flutter/material.dart';
import 'organization_login_screen.dart';
import 'otp_verification_screen.dart';
import 'organization_register_screen.dart';
import 'admin_login_screen.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';

class LoginSelectionScreen extends StatelessWidget {
  const LoginSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Type Selection', style: AppTheme.appBarTitleStyle,),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: AppTheme.formPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.login,
                size: 100,
                color: AppTheme.primaryColor,
              ),
              SizedBox(height: AppTheme.extraLargeSpacing),
              Text(
                'Choose Login Type',
                style: AppTheme.titleStyle,
              ),
              SizedBox(height: AppTheme.extraLargeSpacing),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AdminLoginScreen()),
                    );
                  },
                  style: AppTheme.primaryButtonStyle,
                  child: Text(
                    'Admin Login',
                    style: AppTheme.buttonStyle,
                  ),
                ),
              ),
              SizedBox(height: AppTheme.standardSpacing),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OrganizationLoginScreen()),
                    );
                  },
                  style: AppTheme.primaryButtonStyle,
                  child: Text(
                    'Organization Login',
                    style: AppTheme.buttonStyle,
                  ),
                ),
              ),

              SizedBox(height: AppTheme.standardSpacing),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OtpVerificationScreen()),
                    );
                  },
                  style: AppTheme.primaryButtonStyle,
                  child: Text(
                    'OTP Verification',
                    style: AppTheme.buttonStyle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}