import 'package:flutter_base/data/data_source/sign_up/sign_up_network_data_source.dart';
import 'package:flutter_base/domain/repository/sign_up_repository.dart';

class SignUpRepositoryImpl extends SignUpRepository {
  final SignUpNetworkDataSource _signUpNetworkDataSource;

  SignUpRepositoryImpl(this._signUpNetworkDataSource);

  @override
  Future<String> featureSignUp(String dataRequest) async {
    final response = await _signUpNetworkDataSource.featureSignUp(dataRequest);
    return response ?? '';
  }
}
