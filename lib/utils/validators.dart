class Validators {
  static String? requiredField(String? v, String message) {
    if (v == null || v.trim().isEmpty) return message;
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    return ok ? null : 'Enter a valid email';
  }

  static String? mobile(String? v) {
    if (v == null || v.trim().isEmpty) return 'Mobile No is required';
    final digitsOnly = v.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 7 || digitsOnly.length > 15) {
      return 'Enter a valid mobile number';
    }
    return null;
  }



  static bool hasUpper(String p) => RegExp(r'[A-Z]').hasMatch(p);
  static bool hasLower(String p) => RegExp(r'[a-z]').hasMatch(p);
  static bool hasNumber(String p) => RegExp(r'\d').hasMatch(p);
  static bool hasSpecial(String p) => RegExp(r'[!@#\$%\^&\*\+]').hasMatch(p);
  static bool lengthOk(String p) => p.length >= 8 && p.length <= 30;

  static bool passwordValid(String p) {
    return lengthOk(p) && hasUpper(p) && hasLower(p) && hasNumber(p) && hasSpecial(p);
  }

  static String? password(String? v) {
    final p = v ?? '';
    if (p.isEmpty) return 'Password is required';
    if (!passwordValid(p)) {
      return 'Password must be 8-30 chars with upper, lower, number, special (!@#\$%^&*+)';
    }
    return null;
  }

  static String? confirmPassword(String? v, String original) {
    if (v == null || v.isEmpty) return 'Confirm Password is required';
    if (v != original) return 'Passwords do not match';
    return null;
  }
}
