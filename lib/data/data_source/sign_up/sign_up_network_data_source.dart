import 'package:dio/dio.dart';
import 'package:flutter_base/data/data_source/api_resource.dart';
import 'package:retrofit/retrofit.dart';

part 'sign_up_network_data_source.g.dart';

@RestApi()
abstract class SignUpNetworkDataSource {
  factory SignUpNetworkDataSource(Dio dio, {String baseUrl}) =
      _SignUpNetworkDataSource;

  @POST(signUpPath)
  Future<String?> featureSignUp(@Field('data') String data);
}
