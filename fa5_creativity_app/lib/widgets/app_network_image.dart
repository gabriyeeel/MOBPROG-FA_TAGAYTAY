import 'package:material_ui/material_ui.dart';

class AppNetworkImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Widget placeholder(Widget child) => Container(
      height: height,
      width: width ?? double.infinity,
      color: scheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: child,
    );

    final fallback = placeholder(
      Icon(Icons.restaurant_rounded, size: 40, color: scheme.onSurfaceVariant),
    );

    if (url.isEmpty) return fallback;

    return Image.network(
      url,
      height: height,
      width: width ?? double.infinity,
      fit: fit,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : placeholder(
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}
