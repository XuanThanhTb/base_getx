import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_base/base/data/model/error_response.dart';
import 'package:flutter_base/base/presentation/connectivity/connectivity_controller.dart';
import 'package:flutter_base/base/presentation/mixin/app_loader_mixin.dart';
import 'package:flutter_base/base/presentation/widget/dialog/app_dialog.dart';
import 'package:flutter_base/config/routes/route_navigation.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';
import 'package:flutter_base/config/styles/app_font_weight.dart';
import 'package:get/get.dart';

class BaseController extends GetxController with AppLoaderMixin {
  final errorMessagePresent = RxnString();
  final isError = false.obs;
  Function(String)? onError;

  void consumeState<T>(
    Future<T> function, {
    Function(T)? onSuccess,
    Function(String)? onError,
    bool isShowLoading = true,
  }) {
    this.onError = onError;
    Get.showOverlay<T>(
      asyncFunction: () => function,
      loadingWidget: isShowLoading ? loadingWidget : const SizedBox.shrink(),
      opacityColor: AppColor.transparent,
    ).then((value) {
      errorMessagePresent.value = null;
      isError.value = false;
      onSuccess?.call(value);
    }).onError((error, stackTrace) {
      isError.value = true;
      remoteErrorHandle(error);
    });
  }

  void remoteErrorHandle(Object? error) {
    final handleLossConnection = _handleLossConnectionError(error);
    if (handleLossConnection) {
      return;
    }
    if (error is DioException) {
      errorMessagePresent.value = _handleApiError(error);
    }
    return;
  }

  bool _handleLossConnectionError(Object? error) {
    if (Get.isRegistered<ConnectivityController>() &&
        Get.find<ConnectivityController>().connectionStatus ==
            ConnectivityResult.none) {
      Get.find<ConnectivityController>().showLostConnectionDialog();
      return true;
    }
    return false;
  }

  String? _handleApiError(DioException error) {
    if (error.response?.data != null) {
      final errorResponse = ErrorResponse.fromJson(error.response?.data);

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        Get.find<ConnectivityController>().showLostConnectionDialog();
      } else if (error.type == DioExceptionType.badResponse) {
        // final errorResponse = ErrorResponse.fromJson(error.response?.data);
        // ViewUtils.showToastError(
        //   message: errorResponse.message,
        // );
      }
      if (onError != null) {
        onError!(errorResponse.message);
      } else {
        // ViewUtils.showToastError(
        //   message: errorResponse.message,
        //   marginBottomMobile: AppEdgeInsets.zero,
        // );
      }
      return errorResponse.message;
    }
    return null;
  }

  void showLostConnectionDialog() {
    AppDialog.showAlertDialog(
      child: const Column(
        children: [
          SizedBox(height: 11),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'abc',
              style: TextStyle(
                fontSize: AppFontSize.normal,
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.colorBlack,
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'abc',
            style: TextStyle(
              fontSize: AppFontSize.tiny,
              fontWeight: AppFontWeight.regular,
              color: AppColor.colorBlack,
            ),
          ),
        ],
      ),
      titleRight: 'abc',
      onClickRight: popBack,
    );
  }
}
