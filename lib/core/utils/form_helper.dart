class FormHelper {
  static bool hasNumberAndString(String value) {
    final alphanumeric = RegExp(r'^(?=.*[a-z])(?=.*\d)[a-zA-Z\d]{2,}$');
    return alphanumeric.hasMatch(value);
  }
}
