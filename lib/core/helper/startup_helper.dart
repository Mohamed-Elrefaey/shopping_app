import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping_app/core/constants/app_keys.dart';
import 'package:shopping_app/core/helper/app_secure_storage.dart';
import 'package:shopping_app/core/routes/app_routes.dart';

@lazySingleton
class StartupHelper {
  final AppSecureStorage _secureStorage;
  StartupHelper(this._secureStorage);

  String? _token;
  bool _onboardingDone = false;

  String get token => _token ?? "";

  Future<void> startupAppInit() async {
    await _getToken();
    await _getOnboardingDone();
  }

  Future<void> _getToken() async {
    _token = await _secureStorage.read(AppKeys.token);
  }

  Future<void> _getOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    _onboardingDone = prefs.getBool(AppKeys.onboardingDone) ?? false;
  }

  String initialRoute() {
    if (!_onboardingDone) return AppRoutes.onBoarding;
    if (token.isNotEmpty) return AppRoutes.home;
    return AppRoutes.hello;
  }
}
