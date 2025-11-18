import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_base/base/data/model/base_request.dart';

part 'sign_in_request.g.dart';

@JsonSerializable()
class SignInRequest extends BaseRequest {
  String email;
  String password;

  SignInRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => _$SignInRequestToJson(this);
}
