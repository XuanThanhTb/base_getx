import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/base/presentation/widget/loading_indicator/app_circular_loading_indicator.dart';
import 'package:flutter_base/utils/app_constants.dart';
import 'package:flutter_base/config/styles/app_edge_insets.dart';
import 'app_image_cache_manager.dart';

Widget defaultErrorWidgetBuilder(
  BuildContext context,
  String url,
  dynamic error,
) =>
    Container();

// A widget for handle error image can not load (http error) by
// set default errorWidget and simple check empty URL
class AppCachedNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final Alignment alignment;
  final PlaceholderWidgetBuilder? placeholder;
  final BoxFit? fit;
  final LoadingErrorWidgetBuilder errorWidget;
  final ImageWidgetBuilder? imageBuilder;

  const AppCachedNetworkImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.placeholder,
    this.fit,
    this.imageBuilder,
    this.errorWidget = defaultErrorWidgetBuilder,
  });

  @override
  Widget build(BuildContext context) {
    // simple check for empty url for ignore empty URL error
    if (imageUrl == null ||
        imageUrl!.startsWith(AppParamConstants.networkProtocol) == false ||
        Uri.tryParse(imageUrl!) == null) {
      return errorWidget.call(context, imageUrl ?? '', '');
    }
    final screenSize = MediaQuery.of(context).size;
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      imageBuilder: imageBuilder,
      width: width,
      height: height,
      alignment: alignment,
      placeholder: placeholder ??
          (context, url) => const Padding(
                padding: AppEdgeInsets.all8,
                child: Center(child: AppCircularLoadingIndicator()),
              ),
      fit: fit,
      errorWidget: errorWidget,
      // temporary fix crash
      // this line will resize the image width size to screen size width (max for now)
      // when decode for render
      memCacheWidth: screenSize.width.toInt(),
      cacheManager: AppImageCacheManager(),
    );
  }
}
