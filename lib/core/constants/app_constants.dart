class AppConstants {
  // API Endpoints
  static const String baseUrl = 'http://localhost:8080/api';
  
  // UI Strings - English
  static const Map<String, String> en = {
    'app_name': 'Doctor Tracker Admin',
    'login': 'Login',
    'register': 'Register',
    'forgot_password': 'Forgot Password?',
    'email': 'Email',
    'password': 'Password',
    'confirm_password': 'Confirm Password',
    'name': 'Full Name',
    'phone': 'Phone Number',
    'submit': 'Submit',
    'send_otp': 'Send OTP',
    'verify_otp': 'Verify OTP',
    'reset_password': 'Reset Password',
    'new_password': 'New Password',
    'already_have_account': 'Already have an account?',
    'dont_have_account': 'Don\'t have an account?',
    'sign_in_here': 'Sign in here',
    'sign_up_here': 'Sign up here',
    'login_success': 'Login successful',
    'register_success': 'Registration successful',
    'logout': 'Logout',
    'welcome_back': 'Welcome Back!',
    'hello': 'Hello!',
    'create_account': 'Create Account',
    'enter_details': 'Please enter your details',
    'enter_email_otp': 'Enter Email & OTP',
    'otp_sent': 'OTP sent to your email',
    'password_reset_success': 'Password reset successful',
    'invalid_credentials': 'Invalid email or password',
    'network_error': 'Network error occurred',
    'something_went_wrong': 'Something went wrong',
    'try_again': 'Try Again',
    'back_to_login': 'Back to Login',
    'resend_otp': 'Resend OTP',
    'continue': 'Continue',
    'cancel': 'Cancel',
    'email_required': 'Email is required',
    'email_invalid': 'Please enter a valid email',
    'password_required': 'Password is required',
    'password_too_short': 'Password must be at least 6 characters',
  };
  
  // Validation messages as static properties for backward compatibility
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort = 'Password must be at least 6 characters';
  static const String nameRequired = 'Name is required';
  static const String phoneRequired = 'Phone number is required';
  static const String otpRequired = 'OTP is required';
  static const String otpInvalid = 'Please enter a valid 6-digit OTP';
    
  // UI Strings - Additional languages can be added here
  static const Map<String, String> hi = {
    'app_name': 'डॉक्टर ट्रैकर एडमिन',
    'login': 'लॉगिन',
    'register': 'रजिस्टर',
    'forgot_password': 'पासवर्ड भूल गए?',
    'email': 'ईमेल',
    'password': 'पासवर्ड',
    'confirm_password': 'पासवर्ड की पुष्टि कीजिये',
    'name': 'पूरा नाम',
    'phone': 'फ़ोन नंबर',
    'submit': 'जमा करें',
    'send_otp': 'OTP भेजें',
    'verify_otp': 'OTP सत्यापित करें',
    'reset_password': 'पासवर्ड रीसेट करें',
    'new_password': 'नया पासवर्ड',
    'already_have_account': 'पहले से ही खाता है?',
    'dont_have_account': 'खाता नहीं है?',
    'sign_in_here': 'यहाँ साइन इन करें',
    'sign_up_here': 'यहाँ साइन अप करें',
    'login_success': 'लॉगिन सफल',
    'register_success': 'पंजीकरण सफल',
    'logout': 'लॉगआउट',
    'welcome_back': 'वापसी पर स्वागत है!',
    'hello': 'नमस्ते!',
    'create_account': 'खाता बनाएं',
    'enter_details': 'कृपया अपना विवरण दर्ज करें',
    'enter_email_otp': 'ईमेल और OTP दर्ज करें',
    'otp_sent': 'OTP आपके ईमेल पर भेजा गया',
    'password_reset_success': 'पासवर्ड रीसेट सफल',
    'invalid_credentials': 'अमान्य ईमेल या पासवर्ड',
    'network_error': 'नेटवर्क त्रुटि हुई',
    'something_went_wrong': 'कुछ गलत हो गया',
    'try_again': 'पुनः प्रयास करें',
    'back_to_login': 'लॉगिन पर वापस जाएं',
    'resend_otp': 'OTP पुनः भेजें',
    'continue': 'जारी रखें',
    'cancel': 'रद्द करें',
    'email_required': 'ईमेल आवश्यक है',
    'email_invalid': 'कृपया एक मान्य ईमेल दर्ज करें',
    'password_required': 'पासवर्ड आवश्यक है',
    'password_too_short': 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए',
  };
}

// Language codes
class LanguageCodes {
  static const String english = 'en';
  static const String hindi = 'hi';
  // Add more languages as needed
}