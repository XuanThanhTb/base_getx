import 'package:flutter/services.dart';

class SignupEntity {
  String? hintText;
  TextInputType? keyboardType;
  bool isVisible;
  String? labelText;
  List<TextInputFormatter>? inputFormatters = [];

  SignupEntity({
    this.hintText,
    this.labelText,
    required this.keyboardType,
    required this.isVisible,
    this.inputFormatters,
  });
}
