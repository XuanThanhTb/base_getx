import 'package:flutter_base/base/data/local/local_storage_manager.dart';

class LocalStorageDataSource {
  LocalStorageDataSource(this._sharedPreferencesManager);

  final LocalStorageManager _sharedPreferencesManager;

  Future<void> saveUserId(String userID) async {
    await _sharedPreferencesManager.write(
      LocalStorageKey.dataUser,
      userID,
    );
  }

  Future<String?> getUserId() async {
    final userID = await _sharedPreferencesManager.read(
      LocalStorageKey.dataUser,
    );
    return userID;
  }

  Future<void> deleteUser() =>
      _sharedPreferencesManager.delete(LocalStorageKey.dataUser);

  // Future<MeInfoResponse?> getUserMe() async {
  //   try {
  //     final user = await _sharedPreferencesManager.read(LocalStorageKey.user);
  //     if (user != null) {
  //       final userModel = MeInfoResponse.fromJson(jsonDecode(user));
  //       return userModel;
  //     }
  //     return null;
  //   } on Exception {
  //     return null;
  //   }
  // }
}
