import 'package:material_ui/material_ui.dart';

import '../config/app_constants.dart';
import '../services/meal_service.dart';
import '../widgets/screen_header.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = MealService();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _searchRecipes() {
    final query = _controller.text.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Please enter a recipe or ingredient to search.'),
          ),
        );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchScreen(
          title: 'Search Results',
          loader: () => _service.searchByName(query),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenHeader(
          title: 'PantryHub',
          subtitle: "What's in your pantry?",
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingL,
            vertical: AppSizes.paddingM,
          ),
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _searchRecipes(),
            decoration: InputDecoration(
              hintText: 'Search recipes (e.g. pasta)',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                onPressed: _searchRecipes,
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
