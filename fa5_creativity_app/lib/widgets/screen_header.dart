import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import 'theme_toggle_button.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? bottom;

  const ScreenHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topInset = MediaQuery.of(context).padding.top;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(AppSizes.radiusXL),
      ),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.teal, AppColors.tealMid],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -50,
              top: -50,
              child: _Blob(
                size: 200,
                color: AppColors.orange.withValues(alpha: 0.4),
              ),
            ),
            Positioned(
              right: 60,
              bottom: -30,
              child: _Blob(
                size: 90,
                color: AppColors.sun.withValues(alpha: 0.35),
              ),
            ),
            Positioned(
              left: -30,
              bottom: -40,
              child: _Blob(
                size: 110,
                color: AppColors.cream.withValues(alpha: 0.08),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSizes.paddingL,
                topInset + AppSizes.paddingS,
                AppSizes.paddingL,
                AppSizes.paddingL,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: AppColors.cream,
                          ),
                        ),
                      ),
                      const ThemeToggleButton(),
                    ],
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.cream.withValues(alpha: 0.85),
                    ),
                  ),
                  if (bottom != null) ...[
                    const SizedBox(height: AppSizes.paddingM),
                    bottom!,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;

  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
