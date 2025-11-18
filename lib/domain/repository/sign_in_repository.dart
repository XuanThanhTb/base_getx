import 'package:flutter_base/data/model/response/sign_in/sign_in_response.dart';

abstract class SignInRepository {
  Future<SignInResponse?> featureSigIn(String data);
}
