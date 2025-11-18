import 'package:flutter_base/config/asset_paths/assets_paths.dart';

class JpgImagePaths {
  static String get icSplash => _getImagePath('splash.jpg');

  static String _getImagePath(String imageName) {
    return AssetsPaths.jpgImagesPath + imageName;
  }
}
