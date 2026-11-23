import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../state/app_state.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: isDark ? AppStrings.switchToLight : AppStrings.switchToDark,
      onPressed: () => appState.toggleTheme(isDark),
      color: AppColors.cream,
      icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
    );
  }
}
