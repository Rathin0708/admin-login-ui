import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/themes/app_theme.dart';
import '../core/services/auth_service.dart';
import '../core/utils/language_switcher.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctor Tracker Dashboard', style: AppTheme.appBarTitleStyle,),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          LanguageSwitcher(),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              context.read<AuthService>().logout();
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.health_and_safety,
                size: 100,
                color: AppTheme.primaryColor,
              ),
              SizedBox(height: 24),
              Text(
                'Welcome to Doctor Tracker Admin!',
                style: AppTheme.titleStyle,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppTheme.standardSpacing),
              Text(
                'Manage doctors, appointments, and patient records efficiently.',
                style: AppTheme.bodyStyle.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthService>().logout();
                },
                style: AppTheme.primaryButtonStyle,
                child: Text('Logout', style: AppTheme.buttonStyle,),
              ),
            ],
          ),
        ),
      ),
    );
  }
}