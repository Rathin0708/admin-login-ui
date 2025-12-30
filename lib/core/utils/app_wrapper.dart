import 'package:doctor_traker_admin_super_admin/core/services/auth_service.dart' show AuthService;
import 'package:doctor_traker_admin_super_admin/views/home_screen.dart' show HomeScreen;
import 'package:doctor_traker_admin_super_admin/views/splash_screen.dart' show SplashScreen;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppWrapper extends StatelessWidget {
  const AppWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthService>(
      builder: (context, authService, child) {
        // Show splash screen initially, then check auth status
        if (!authService.checkTokenValidity().asFuture().isCompleted) {
          return const SplashScreen();
        }
        
        // If authenticated, show home screen; otherwise, show splash/login flow
        return authService.isAuthenticated 
            ? const HomeScreen() 
            : const SplashScreen();
      },
    );
  }
}