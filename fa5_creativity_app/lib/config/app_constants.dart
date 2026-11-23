import 'package:material_ui/material_ui.dart';

class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1';
  static const String apiKey = '1';
  static const Duration timeout = Duration(seconds: 12);
}

class AppColors {
  AppColors._();

  static const Color teal = Color(0xFF013230);
  static const Color tealMid = Color(0xFF0F5C58);
  static const Color cream = Color(0xFFF3EBDD);
  static const Color orange = Color(0xFFFF6A1F);
  static const Color sun = Color(0xFFFEDF17);

  static const Color lightBackground = cream;
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightMuted = Color(0xFF5A6F6D);
  static const Color lightOutline = Color(0xFFD9CFBA);
  static const Color lightHighest = Color(0xFFEADFC9);
  static const Color lightChip = Color(0xFFFFE6D5);

  static const Color darkBackground = Color(0xFF0A1F1E);
  static const Color darkSurface = Color(0xFF123533);
  static const Color darkMuted = Color(0xFFA9BDBA);
  static const Color darkOutline = Color(0xFF2B4B48);
  static const Color darkHighest = Color(0xFF1B4643);

  static const Color error = Color(0xFFD64545);
}

class AppSizes {
  AppSizes._();

  static const double paddingS = 8;
  static const double paddingM = 16;
  static const double paddingL = 24;
  static const double radius = 16;
  static const double radiusL = 24;
  static const double radiusXL = 32;
  static const double cardImageHeight = 180;
  static const double detailImageHeight = 320;
  static const double surpriseImageHeight = 260;
  static const double iconBubble = 96;
  static const double navBarHeight = 72;
  static const double sheetHeight = 24;
  static const double sheetRadius = 24;
  static const double accentBarWidth = 5;
  static const double accentBarHeight = 20;
}

class AppStrings {
  AppStrings._();

  static const String appName = 'PantryHub';
  static const String tagline = "What's in your pantry?";

  static const String tabExplore = 'Explore';
  static const String tabSurprise = 'Surprise';

  static const String findingRecipes = 'Finding recipes...';
  static const String exploreSubtitle = 'Search a dish or browse a category';
  static const String searchHint = 'Search recipes (e.g. pasta)';
  static const String browseCategories = 'Browse by category';

  static const String surpriseMe = 'Surprise me';
  static const String surpriseSubtitle = 'Can\'t decide? Let fate pick dinner.';
  static const String surpriseIntroTitle = 'Feeling indecisive?';
  static const String surpriseIntroMessage =
      'Tap the button and we\'ll pick a random recipe for you.';
  static const String surpriseLoading = 'Rolling the dice...';
  static const String spinAgain = 'Spin again';
  static const String viewRecipe = 'View recipe';

  static const String ingredients = 'Ingredients';
  static const String instructions = 'Instructions';
  static const String statSteps = 'Steps';
  static const String statCategory = 'Category';
  static const String loadingRecipe = 'Loading recipe...';
  static const String recipeNotFoundTitle = 'Recipe not found';
  static const String recipeNotFoundMessage =
      'This recipe is no longer available.';

  static const String switchToLight = 'Switch to light mode';
  static const String switchToDark = 'Switch to dark mode';

  static const String noResultsTitle = 'No recipes found';
  static const String noResultsMessage =
      'Try another dish name or browse a different category.';
  static const String errorTitle = 'Something went wrong';
  static const String retry = 'Try again';
  static const String noInternet =
      'No internet connection. Check your network and try again.';
  static const String timeoutMessage =
      'The server took too long to respond. Please try again.';
  static const String serverError =
      'The recipe server is having problems. Please try again later.';
  static const String unknownError = 'Unexpected error. Please try again.';

  static String recipeCount(int count) =>
      count == 1 ? '1 recipe' : '$count recipes';
}
