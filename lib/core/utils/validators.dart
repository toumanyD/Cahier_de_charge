class Validators {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Email requis";
    }
    if (!value.contains('@')) {
      return "Email invalide";
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.length < 6) {
      return "Mot de passe min 6 caractères";
    }
    return null;
  }
}
