import 'package:flutter/foundation.dart';
import '../core/utils/api_service.dart';
import '../core/models/user_model.dart';
import '../core/services/shared_pref_service.dart';
import '../core/constants/app_constants.dart';

class LoginViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Login method
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _setErrorMessage(null);
    
    try {
      final result = await _apiService.login(email, password);
      
      if (result['success']) {
        // Save user data and token
        var data = result['data'];
        String? token = data['token'] ?? data['user']?['token'];
        
        if (token == null) {
          _setErrorMessage('Token not found in response');
          _setLoading(false);
          return false;
        }
        
        await SharedPrefService.saveToken(token);
        await SharedPrefService.saveUser(User.fromJson(data['user'] ?? data).toJson().toString());
        
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage(result['message']);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage(AppConstants.en['something_went_wrong']!);
      _setLoading(false);
      return false;
    }
  }

  // Forgot Password - Send OTP
  Future<bool> sendForgotPasswordOTP(String email) async {
    _setLoading(true);
    _setErrorMessage(null);
    
    try {
      final result = await _apiService.sendForgotPasswordOTP(email);
      
      if (result['success']) {
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage(result['message']);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage(AppConstants.en['something_went_wrong']!);
      _setLoading(false);
      return false;
    }
  }

  // Verify OTP and Reset Password
  Future<bool> verifyOTPAndResetPassword(String email, String otp, String newPassword) async {
    _setLoading(true);
    _setErrorMessage(null);
    
    try {
      final result = await _apiService.verifyOTPAndResetPassword(email, otp, newPassword);
      
      if (result['success']) {
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage(result['message']);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage(AppConstants.en['something_went_wrong']!);
      _setLoading(false);
      return false;
    }
  }

  // Verify Gmail OTP
  Future<bool> verifyGmailOTP(String email, String otp) async {
    _setLoading(true);
    _setErrorMessage(null);
    
    try {
      final result = await _apiService.verifyGmailOTP(email, otp);
      
      if (result['success']) {
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage(result['message']);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage(AppConstants.en['something_went_wrong']!);
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setErrorMessage(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _setErrorMessage(null);
  }
}