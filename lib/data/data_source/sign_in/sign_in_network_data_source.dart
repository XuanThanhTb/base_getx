import 'package:dio/dio.dart';
import 'package:flutter_base/data/model/response/sign_in/sign_in_response.dart';
import 'package:flutter_base/data/data_source/api_resource.dart';
import 'package:retrofit/retrofit.dart';

part 'sign_in_network_data_source.g.dart';

@RestApi()
abstract class SingInNetworkDataSource {
  factory SingInNetworkDataSource(Dio dio, {String baseUrl}) =
      _SingInNetworkDataSource;

  @POST(signInPath)
  Future<SignInResponse?> featureLogin(@Field('data') String data);
}
