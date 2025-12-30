import 'package:doctor_traker_admin_super_admin/views/login_selection_screen.dart' show LoginSelectionScreen;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/themes/app_theme.dart';
import 'core/utils/localization_service.dart';
import 'viewmodels/login_viewmodel.dart';
import 'viewmodels/register_viewmodel.dart';
import 'core/services/auth_service.dart';
import 'views/splash_screen.dart';
import 'views/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => RegisterViewModel()),
        ChangeNotifierProvider(create: (_) => LocalizationService()),
        ChangeNotifierProvider(create: (_) => AuthService()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocalizationService>(
      builder: (context, localizationService, child) {
        return MaterialApp(
          title: 'Doctor Tracker Admin',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: localizationService.supportedLocales,
          locale: Locale(localizationService.languageCode),
          home: LoginSelectionScreen(),
        );
      },
    );
  }
}

// Widget to handle authentication state
class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthService>(
      builder: (context, authService, child) {
        // If we haven't checked auth status yet, show splash
        if (authService.token == null && !authService.isAuthenticated) {
          // Check token validity on app start
          authService.checkTokenValidity();
          return const SplashScreen();
        }
        
        // If authenticated, show home; otherwise, show login
        return authService.isAuthenticated 
            ? const HomeScreen()
            : const LoginSelectionScreen();
      },
    );
  }
}