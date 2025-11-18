import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_base/utils/app_constants.dart';

/// Folk from DefaultCacheManager (the default that CachedNetworkImage using)
class AppImageCacheManager extends CacheManager with ImageCacheManager {
  static final AppImageCacheManager _instance = AppImageCacheManager._();

  AppImageCacheManager._()
      : super(
          Config(
            AppParamConstants.cacheKey,
            maxNrOfCacheObjects: AppParamConstants.maxNumberOfCacheImages,
          ),
        );

  factory AppImageCacheManager() {
    return _instance;
  }
}
