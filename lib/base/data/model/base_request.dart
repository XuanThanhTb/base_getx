import 'package:flutter_base/utils/service/convert.dart';
import 'package:flutter_base/utils/service/service.dart';

const String _apiKey = "viaviweb";

abstract class BaseRequest {
  BaseRequest();

  String salt = saltString;
  String sign = ConvertUtils.generateMd5(_apiKey + saltString);
  static String saltString = "${ServiceUtils.getRandomSalt(900)}";
}
