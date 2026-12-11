import 'package:material_ui/material_ui.dart';
import 'package:mock_project/consts/colors/app_colors.dart';

class AppThemes {
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.primary),
  );
  static final ThemeData dark = ThemeData(
    colorScheme: ColorScheme.dark(primary: AppColors.primary),
  );
}
