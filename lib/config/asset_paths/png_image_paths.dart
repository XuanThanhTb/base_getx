import 'package:flutter_base/config/asset_paths/assets_paths.dart';

class PngImagePaths {
  static String get addIcon => _getImagePath('add_icon.png');

  static String _getImagePath(String imageName) {
    return AssetsPaths.pngImagesPath + imageName;
  }
}
