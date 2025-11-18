import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get/get.dart';
import 'package:flutter_base/base/data/network/dio_helper.dart';
import 'package:flutter_base/base/data/network/interceptor/api_interceptors.dart';
import 'package:flutter_base/data/data_source/sign_in/sign_in_network_data_source.dart';
import 'package:flutter_base/data/data_source/sign_up/sign_up_network_data_source.dart';
import 'package:flutter_base/config/app_flavor.dart';

class NetworkBinding extends Bindings {
  final baseUrl = FlavorConfig.instance.values.baseUrl;
  final dio = Dio();

  @override
  void dependencies() {
    _bindingInterceptor();
    _bindingDio();
    _bindingApiClient();
  }

  void _bindingInterceptor() {
    Get.put(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
    Get.put(AuthInterceptors());
  }

  Future<void> _bindingDio() async {
    Get.put(dio);
    DioHelper.configApiDio(dio: dio, baseUrl: baseUrl);
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        // Don't trust any certificate just because their root cert is trusted.
        final HttpClient client =
            HttpClient(context: SecurityContext(withTrustedRoots: false));
        // You can test the intermediate / root cert here. We just ignore it.
        client.badCertificateCallback = (cert, host, port) => true;
        return client;
      },
    );
    dio.interceptors.addAll([
      Get.find<AuthInterceptors>(),
      Get.find<LogInterceptor>(),
    ]);
  }

  void _bindingApiClient() {
    final dio = Get.find<Dio>();
    Get.put<SingInNetworkDataSource>(SingInNetworkDataSource(dio));
    Get.put<SignUpNetworkDataSource>(SignUpNetworkDataSource(dio));
  }
}
