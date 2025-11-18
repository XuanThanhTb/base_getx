import 'dart:convert';

import 'package:crypto/crypto.dart';

class ConvertUtils {
  ConvertUtils._();

  static String generateMd5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  static String convertObjectToBase64(Object value) {
    final data = json.encode(value);
    return base64.encode(utf8.encoder.convert(data));
  }
}
