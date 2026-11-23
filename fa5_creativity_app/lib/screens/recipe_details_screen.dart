import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/app_network_image.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_widget.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_tile.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;
  final String title;
  final String? thumbnail;
  final Meal? initialMeal;

  const RecipeDetailsScreen({
    super.key,
    required this.mealId,
    required this.title,
    this.thumbnail,
    this.initialMeal,
  });

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final _service = MealService();
  final _scroll = ScrollController();

  Meal? _meal;
  bool _loading = true;
  bool _notFound = false;
  bool _showTitle = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    if (widget.initialMeal != null) {
      _meal = widget.initialMeal;
      _loading = false;
    } else {
      _load();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    final show =
        _scroll.hasClients &&
        _scroll.offset > AppSizes.detailImageHeight - kToolbarHeight - 48;
    if (show != _showTitle) setState(() => _showTitle = show);
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
      _notFound = false;
    });
    try {
      final meal = await _service.getMealDetails(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _notFound = meal == null;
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

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return _statusScaffold(
        const LoadingWidget(message: AppStrings.loadingRecipe),
      );
    }
    if (_error != null) {
      return _statusScaffold(ErrorView(message: _error!, onRetry: _load));
    }
    final meal = _meal;
    if (_notFound || meal == null) {
      return _statusScaffold(
        const EmptyState(
          title: AppStrings.recipeNotFoundTitle,
          message: AppStrings.recipeNotFoundMessage,
          icon: Icons.menu_book_outlined,
        ),
      );
    }
    return _buildContent(meal);
  }

  Widget _statusScaffold(Widget body) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, overflow: TextOverflow.ellipsis),
      ),
      body: body,
    );
  }

  Widget _buildContent(Meal meal) {
    final theme = Theme.of(context);
    final total = meal.ingredients.length;
    final steps = meal.steps;

    return Scaffold(
      body: CustomScrollView(
        controller: _scroll,
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: AppSizes.detailImageHeight,
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: AnimatedOpacity(
              opacity: _showTitle ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: Text(
                meal.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingS),
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.cream.withValues(alpha: 0.95),
                  foregroundColor: AppColors.teal,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'meal-${meal.id}',
                    child: AppNetworkImage(url: meal.thumbnail),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [Color(0x73000000), Color(0x00000000)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Rounded "sheet" that overlaps the photo.
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(AppSizes.sheetHeight),
              child: Container(
                height: AppSizes.sheetHeight,
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSizes.sheetRadius),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.paddingL,
                0,
                AppSizes.paddingL,
                AppSizes.paddingL,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: theme.textTheme.headlineSmall),
                  if (meal.area.isNotEmpty || meal.tags.isNotEmpty) ...[
                    const SizedBox(height: AppSizes.paddingS),
                    Wrap(
                      spacing: AppSizes.paddingS,
                      runSpacing: AppSizes.paddingS,
                      children: [
                        if (meal.area.isNotEmpty)
                          Chip(
                            avatar: const Icon(Icons.public, size: 18),
                            label: Text(meal.area),
                          ),
                        ...meal.tags.map((t) => Chip(label: Text(t))),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSizes.paddingM),
                  Row(
                    children: [
                      Expanded(
                        child: StatTile(
                          icon: Icons.shopping_basket_outlined,
                          value: '$total',
                          label: AppStrings.ingredients,
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingS),
                      Expanded(
                        child: StatTile(
                          icon: Icons.format_list_numbered_rounded,
                          value: '${steps.length}',
                          label: AppStrings.statSteps,
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingS),
                      Expanded(
                        child: StatTile(
                          icon: Icons.restaurant_menu_rounded,
                          value: meal.category.isEmpty ? '-' : meal.category,
                          label: AppStrings.statCategory,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.paddingL),
                  const SectionTitle(title: AppStrings.ingredients),
                  const SizedBox(height: AppSizes.paddingS),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Column(
                      children: [
                        for (var i = 0; i < total; i++) ...[
                          if (i > 0) const Divider(height: 1),
                          _buildIngredientRow(meal.ingredients[i]),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingL),
                  const SectionTitle(title: AppStrings.instructions),
                  const SizedBox(height: AppSizes.paddingM),
                  for (var i = 0; i < steps.length; i++)
                    _buildStep(i + 1, steps[i]),
                  const SizedBox(height: AppSizes.paddingL),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientRow(Ingredient ingredient) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingM,
        vertical: 12,
      ),
      child: Row(
        children: [
          Icon(Icons.circle, size: 8, color: scheme.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              ingredient.name,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
              ),
            ),
          ),
          Text(
            ingredient.measure,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildStep(int number, RecipeStep step) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: scheme.secondary,
            child: Text(
              '$number',
              style: TextStyle(
                color: scheme.onSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (step.heading != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      step.heading!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                Text(step.text, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
