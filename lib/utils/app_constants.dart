class AppParamConstants {
  AppParamConstants._();

  ///Code
  static const int code400 = 400;
  static const int code200 = 200;

  /// Text Field Constants
  static const locale = 'eu';
  static const int max64Characters = 64;
  static const int maxLimitText = 19;

  /// Image cache network
  static const networkProtocol = 'http';
  // the name of cache folder
  static const cacheKey = 'appLibCachedImageData';

  // total cache image -> 1-3mb/image -> total about 1GB-3GB cache size
  static const maxNumberOfCacheImages = 1000;
}
