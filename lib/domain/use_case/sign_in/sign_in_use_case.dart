import 'package:flutter_base/base/domain/base_use_case.dart';
import 'package:flutter_base/data/model/response/sign_in/sign_in_response.dart';
import 'package:flutter_base/domain/entity/sign_in_entity.dart';
import 'package:flutter_base/domain/repository/sign_in_repository.dart';

class SignInUseCase extends UseCase<String, SignInEntity?> {
  final SignInRepository _signInRepository;

  SignInUseCase(this._signInRepository);

  @override
  Future<SignInEntity?> execute(String input) async {
    final data = SignInResponse('Nguyen Van A', 'nguyenvana@gmail.com');
    return SignInEntity.fromSignInResponse(data);
  }
}
