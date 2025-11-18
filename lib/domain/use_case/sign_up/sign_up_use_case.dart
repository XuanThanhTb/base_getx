import 'package:flutter_base/base/domain/base_use_case.dart';
import 'package:flutter_base/domain/repository/sign_up_repository.dart';

class SignUpUseCase extends UseCase<String, String> {
  final SignUpRepository _signUpRepository;

  SignUpUseCase(this._signUpRepository);
  @override
  Future<String> execute(String input) async {
    final data = await _signUpRepository.featureSignUp(input);
    return data;
  }
}
