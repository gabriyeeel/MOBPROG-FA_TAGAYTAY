import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';

class IconBubble extends StatelessWidget {
  final IconData icon;
  final Color color;

  const IconBubble({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.iconBubble,
      height: AppSizes.iconBubble,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 44, color: color),
    );
  }
}
