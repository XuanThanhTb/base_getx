import 'package:flutter_base/data/model/response/sign_in/sign_in_response.dart';
import 'package:flutter_base/data/data_source/sign_in/sign_in_network_data_source.dart';
import 'package:flutter_base/domain/repository/sign_in_repository.dart';

class SignInRepositoryImpl extends SignInRepository {
  final SingInNetworkDataSource _singInNetworkDataSource;

  SignInRepositoryImpl(this._singInNetworkDataSource);
  @override
  Future<SignInResponse?> featureSigIn(String data) async {
    final response = await _singInNetworkDataSource.featureLogin(data);
    return response;
  }
}
