class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email required';
    }
    // Simple regex for email
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+');
    if (!regex.hasMatch(value)) {
      return 'Invalid email';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.length < 6) {
      return 'Minimum 6 characters';
    }
    return null;
  }
}
