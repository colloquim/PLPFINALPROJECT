// utils/helpers.dart
class Helpers {
  static String formatCurrency(double amount) {
    return '${AppConstants.currency} ${amount.toStringAsFixed(2)}';
  }

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static bool isEmailValid(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }
}
