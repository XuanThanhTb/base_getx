import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_base/base/data/network/content_type.dart';

class AuthInterceptors extends InterceptorsWrapper {
  String? accessToken;
  String? deviceId;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log('data: $err' as num);
    super.onError(err, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // if (response.data is Map &&
    //     response.data[AppUrlParam.keyData] is Map &&
    //     response.data[AppUrlParam.keyData][AppUrlParam.keyAccessToken] !=
    //         null) {
    //   accessToken =
    //       response.data[AppUrlParam.keyData][AppUrlParam.keyAccessToken];
    // }
    super.onResponse(response, handler);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _setHeader(options);

    /// Add access token to header before request
    // if (accessToken != null) {
    //   options.headers[AppUrlParam.keyAuthorization] =
    //       '${AppUrlParam.keyBearer} $accessToken';
    // }

    super.onRequest(options, handler);
  }

  Future<void> _setHeader(RequestOptions options) async {
    options.headers['Content-Type'] = ContentTypeHeader.formUrlencoded;
  }
}
