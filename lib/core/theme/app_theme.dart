import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.offWhite,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryOrange),
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.white),
  );
}
