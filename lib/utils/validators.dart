import 'package:face_app/config/constants.dart';

class Validators {
  static String? validateUserId(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.invalidUserIdEmpty;
    }
    if (value.length < AppConstants.minUserIdLength) {
      return 'ID deve ter no mínimo ${AppConstants.minUserIdLength} caracteres';
    }
    if (value.length > AppConstants.maxUserIdLength) {
      return 'ID deve ter no máximo ${AppConstants.maxUserIdLength} caracteres';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.invalidNameEmpty;
    }
    if (value.length < AppConstants.minNameLength) {
      return 'Nome deve ter no mínimo ${AppConstants.minNameLength} caracteres';
    }
    if (value.length > AppConstants.maxNameLength) {
      return 'Nome deve ter no máximo ${AppConstants.maxNameLength} caracteres';
    }
    return null;
  }

  static String? validateOptionalUserId(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Campo opcional
    }
    if (value.length < AppConstants.minUserIdLength) {
      return 'ID deve ter no mínimo ${AppConstants.minUserIdLength} caracteres';
    }
    return null;
  }
}
