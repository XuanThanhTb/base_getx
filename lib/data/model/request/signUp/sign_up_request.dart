import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_base/base/data/model/base_request.dart';

part 'sign_up_request.g.dart';

@JsonSerializable()
class SignUpRequest extends BaseRequest {
  String name;
  String email;
  String password;

  SignUpRequest(
      {required this.name, required this.email, required this.password});

  Map<String, dynamic> toJson() => _$SignUpRequestToJson(this);
}
