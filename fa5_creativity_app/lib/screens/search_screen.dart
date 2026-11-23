import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_widget.dart';
import '../widgets/meal_card.dart';
import 'recipe_details_screen.dart';

class SearchScreen extends StatefulWidget {
  final String title;
  final Future<List<MealSummary>> Function() loader;

  const SearchScreen({super.key, required this.title, required this.loader});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<MealSummary> _meals = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool showSpinner = true}) async {
    if (showSpinner) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final meals = await widget.loader();
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _error = null;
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
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const LoadingWidget(message: AppStrings.findingRecipes);
    }
    if (_error != null) return ErrorView(message: _error!, onRetry: _load);
    if (_meals.isEmpty) return const EmptyState();

    return RefreshIndicator(
      onRefresh: () => _load(showSpinner: false),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSizes.paddingM),
        itemCount: _meals.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(
                left: AppSizes.paddingS,
                bottom: AppSizes.paddingS,
              ),
              child: Text(
                AppStrings.recipeCount(_meals.length),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            );
          }
          final meal = _meals[index - 1];
          return MealCard(
            meal: meal,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeDetailsScreen(
                  mealId: meal.id,
                  title: meal.name,
                  thumbnail: meal.thumbnail,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
