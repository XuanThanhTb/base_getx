import 'package:flutter_base/config/asset_paths/assets_paths.dart';

class SvgImagePaths {
  // static String get addIcon => _getImagePath('add_icon.svg');

  static String _getImagePath(String imageName) {
    return AssetsPaths.svgImagesPath + imageName;
  }
}
