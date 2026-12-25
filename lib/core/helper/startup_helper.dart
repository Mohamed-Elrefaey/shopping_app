import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/constants/app_keys.dart';
import 'package:shopping_app/core/helper/app_secure_storage.dart';
import 'package:shopping_app/core/routes/app_routes.dart';

@lazySingleton
class StartupHelper {
  final AppSecureStorage _secureStorage;
  StartupHelper(this._secureStorage);

  String? _token;

  String get token => _token ?? "";

  Future<void> startupAppInit() async {
    await _getToken();
  }

  Future<void> _getToken() async {
    _token = await _secureStorage.read(AppKeys.token);
  }

  String initialRoute() {
    if (token.isNotEmpty) {
      return AppRoutes.appSection;
    } else {
      return AppRoutes.register;
    }
  }
}
