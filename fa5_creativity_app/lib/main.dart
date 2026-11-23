import 'package:material_ui/material_ui.dart';

import 'config/app_constants.dart';
import 'config/app_theme.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';

void main() {
  runApp(const PantryHubApp());
}

class PantryHubApp extends StatelessWidget {
  const PantryHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: appState.themeMode,
          home: const MainShell(),
        );
      },
    );
  }
}
