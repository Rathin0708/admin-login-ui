import 'package:flutter/foundation.dart';
import '../core/utils/api_service.dart';
import '../core/models/user_model.dart';
import '../core/services/shared_pref_service.dart';
import '../core/constants/app_constants.dart';

class RegisterViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Register method
  Future<bool> register(String name, String email, String password, String phone) async {
    _setLoading(true);
    _setErrorMessage(null);
    
    try {
      final result = await _apiService.register(name, email, password, phone);
      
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