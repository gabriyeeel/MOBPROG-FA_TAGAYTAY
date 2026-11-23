import 'package:material_ui/material_ui.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final String imageUrl;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: imageUrl.isEmpty
          ? null
          : CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
      label: Text(label),
      onPressed: onTap,
    );
  }
}
