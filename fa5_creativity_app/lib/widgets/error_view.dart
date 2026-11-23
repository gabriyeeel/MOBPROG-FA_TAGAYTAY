import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import 'icon_bubble.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBubble(
              icon: Icons.cloud_off_rounded,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: AppSizes.paddingM),
            Text(AppStrings.errorTitle, style: theme.textTheme.headlineSmall),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSizes.paddingL),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text(AppStrings.retry),
            ),
          ],
        ),
      ),
    );
  }
}
