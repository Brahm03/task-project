import 'package:material_ui/material_ui.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:mock_project/consts/themes/app_themes.dart';
import 'package:mock_project/screens/todo_screen.dart';
import 'package:toastification/toastification.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
      light: AppThemes.light,
      dark: AppThemes.dark,
      initial: AdaptiveThemeMode.system,
      builder: (light, dark) => ToastificationWrapper(
        child: MaterialApp(
          darkTheme: dark,
          theme: light,
          debugShowCheckedModeBanner: false,
          title: 'Mock project',
          home: TodoScreen(),
        ),
      ),
    );
  }
}
