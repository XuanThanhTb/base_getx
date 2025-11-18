import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:flutter_base/base/data/local/local_storage_manager.dart';
import 'package:flutter_base/utils/service/local_storage_data_source.dart';

class LocalBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    await _bindingSharedPreferences();
  }

  Future<void> _bindingSharedPreferences() async {
    const nonAuthStorage = FlutterSecureStorage();

    Get.put<FlutterSecureStorage>(
      nonAuthStorage,
    );
    Get.put(
      LocalStorageManager(
        Get.find<FlutterSecureStorage>(),
      ),
    );
    Get.put(LocalStorageDataSource(Get.find<LocalStorageManager>()));
  }
}
