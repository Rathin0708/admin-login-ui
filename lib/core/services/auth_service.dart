import 'package:flutter/foundation.dart';
import 'shared_pref_service.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  String? get token => _token;

  AuthService() {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    _token = await SharedPrefService.getToken();
    _isAuthenticated = _token != null;
    notifyListeners();
  }

  Future<void> login(String token) async {
    _token = token;
    _isAuthenticated = true;
    await SharedPrefService.saveToken(token);
    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    _isAuthenticated = false;
    await SharedPrefService.removeUser();
    notifyListeners();
  }

  Future<bool> checkTokenValidity() async {
    String? token = await SharedPrefService.getToken();
    _isAuthenticated = token != null;
    _token = token;
    notifyListeners();
    return _isAuthenticated;
  }
}