import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import 'icon_bubble.dart';

class EmptyState extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;

  const EmptyState({
    super.key,
    this.title = AppStrings.noResultsTitle,
    this.message = AppStrings.noResultsMessage,
    this.icon = Icons.search_off_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBubble(icon: icon, color: theme.colorScheme.secondary),
            const SizedBox(height: AppSizes.paddingM),
            Text(title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
