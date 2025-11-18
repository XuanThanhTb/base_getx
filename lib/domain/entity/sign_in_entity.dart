import 'package:flutter_base/data/model/response/sign_in/sign_in_response.dart';

///--------Note--------
///Tạo entity riêng cho từng màn hình để trách
///sự thay đổi dữ liệu của response api server
///----------<Demo với màn hình Login>----
class SignInEntity {
  String name;
  String email;

  SignInEntity({required this.name, required this.email});

  factory SignInEntity.fromSignInResponse(SignInResponse signInResponse) {
    return SignInEntity(
        name: signInResponse.name ?? '', email: signInResponse.email ?? '');
  }
}
