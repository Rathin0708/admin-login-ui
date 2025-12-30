import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';
  
  // Headers for API requests
  Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  // Login API
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: headers,
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        return {
          'success': true,
          'data': responseBody,
        };
      } else {
        var errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorBody['message'] ?? errorBody['error'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Register API
  Future<Map<String, dynamic>> register(String name, String email, String password, String phone) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: headers,
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        }),
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        var responseBody = jsonDecode(response.body);
        return {
          'success': true,
          'data': responseBody,
        };
      } else {
        var errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorBody['message'] ?? errorBody['error'] ?? 'Registration failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Forgot Password - Send OTP
  Future<Map<String, dynamic>> sendForgotPasswordOTP(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: headers,
        body: jsonEncode({'email': email}),
      );
      
      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'OTP sent successfully to your email',
        };
      } else {
        var errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorBody['message'] ?? errorBody['error'] ?? 'Failed to send OTP',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Verify OTP and Reset Password
  Future<Map<String, dynamic>> verifyOTPAndResetPassword(String email, String otp, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/reset-password'),
        headers: headers,
        body: jsonEncode({
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
        }),
      );
      
      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Password reset successfully',
        };
      } else {
        var errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorBody['message'] ?? errorBody['error'] ?? 'Failed to reset password',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Verify Gmail OTP
  Future<Map<String, dynamic>> verifyGmailOTP(String email, String otp) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/verify-otp'),
        headers: headers,
        body: jsonEncode({
          'email': email,
          'otp': otp,
        }),
      );
      
      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        return {
          'success': true,
          'data': responseBody,
        };
      } else {
        var errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'message': errorBody['message'] ?? errorBody['error'] ?? 'Invalid OTP',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }
}