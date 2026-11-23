import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/app_network_image.dart';
import '../widgets/error_view.dart';
import '../widgets/icon_bubble.dart';
import '../widgets/loading_widget.dart';
import '../widgets/screen_header.dart';
import 'recipe_details_screen.dart';

class SurpriseScreen extends StatefulWidget {
  const SurpriseScreen({super.key});

  @override
  State<SurpriseScreen> createState() => _SurpriseScreenState();
}

class _SurpriseScreenState extends State<SurpriseScreen> {
  final _service = MealService();

  Meal? _meal;
  bool _loading = false;
  String? _error;

  Future<void> _spin() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meal = await _service.getRandomMeal();
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _error = meal == null ? AppStrings.unknownError : null;
        _loading = false;
      });
    } on MealServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  void _open(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailsScreen(
          mealId: meal.id,
          title: meal.name,
          thumbnail: meal.thumbnail,
          initialMeal: meal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenHeader(
          title: AppStrings.surpriseMe,
          subtitle: AppStrings.surpriseSubtitle,
        ),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildBody() {
    if (_loading)
      return const LoadingWidget(message: AppStrings.surpriseLoading);
    if (_error != null) return ErrorView(message: _error!, onRetry: _spin);
    final meal = _meal;
    if (meal == null) return _buildIntro();
    return _buildResult(meal);
  }

  Widget _buildIntro() {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBubble(
              icon: Icons.casino_rounded,
              color: theme.colorScheme.secondary,
            ),
            const SizedBox(height: AppSizes.paddingM),
            Text(
              AppStrings.surpriseIntroTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              AppStrings.surpriseIntroMessage,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSizes.paddingL),
            ElevatedButton.icon(
              onPressed: _spin,
              icon: const Icon(Icons.casino_rounded),
              label: const Text(AppStrings.surpriseMe),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(Meal meal) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppNetworkImage(
              url: meal.thumbnail,
              height: AppSizes.surpriseImageHeight,
            ),
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: AppSizes.paddingS),
                  Wrap(
                    spacing: AppSizes.paddingS,
                    runSpacing: AppSizes.paddingS,
                    children: [
                      if (meal.category.isNotEmpty)
                        Chip(
                          avatar: const Icon(Icons.category_outlined, size: 18),
                          label: Text(meal.category),
                        ),
                      if (meal.area.isNotEmpty)
                        Chip(
                          avatar: const Icon(Icons.public, size: 18),
                          label: Text(meal.area),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.paddingM),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _spin,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text(AppStrings.spinAgain),
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingS),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _open(meal),
                          child: const Text(AppStrings.viewRecipe),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
