
class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Name must have at least 3 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || !RegExp(r'^\d{10,11}$').hasMatch(value)) {
      return 'Use 10 or 11 digits, numbers only';
    }
    return null;
  }
}
