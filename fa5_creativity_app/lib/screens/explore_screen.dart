import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/category_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_widget.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_title.dart';
import 'search_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _service = MealService();
  final _controller = TextEditingController();

  List<MealCategory> _categories = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final categories = await _service.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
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

  void _search() {
    final query = _controller.text.trim();
    if (query.isEmpty) return;
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchScreen(
          title: 'Results for "$query"',
          loader: () => _service.searchByName(query),
        ),
      ),
    );
  }

  void _openCategory(MealCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchScreen(
          title: category.name,
          loader: () => _service.filterByCategory(category.name),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: (_) => _search(),
      cursorColor: AppColors.teal,
      style: const TextStyle(color: AppColors.teal),
      decoration: InputDecoration(
        hintText: AppStrings.searchHint,
        hintStyle: TextStyle(color: AppColors.teal.withValues(alpha: 0.55)),
        fillColor: AppColors.cream,
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.teal),
        suffixIcon: IconButton(
          onPressed: _search,
          icon: const Icon(Icons.arrow_forward_rounded, color: AppColors.teal),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: const BorderSide(color: AppColors.orange, width: 2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScreenHeader(
          title: AppStrings.appName,
          subtitle: AppStrings.tagline,
          bottom: _buildSearchField(),
        ),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildBody() {
    if (_loading) return const LoadingWidget();
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadCategories);
    }
    if (_categories.isEmpty) return const EmptyState();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(
            AppSizes.paddingL,
            AppSizes.paddingL,
            AppSizes.paddingL,
            AppSizes.paddingS,
          ),
          child: SectionTitle(title: AppStrings.browseCategories),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.paddingM,
              AppSizes.paddingS,
              AppSizes.paddingM,
              AppSizes.paddingM,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSizes.paddingS,
              crossAxisSpacing: AppSizes.paddingS,
              childAspectRatio: 1.15,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              return CategoryTile(
                label: category.name,
                imageUrl: category.thumbnail,
                onTap: () => _openCategory(category),
              );
            },
          ),
        ),
      ],
    );
  }
}
