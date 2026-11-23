class Ingredient {
  final String name;
  final String measure;

  const Ingredient({required this.name, required this.measure});
}

class MealSummary {
  final String id;
  final String name;
  final String thumbnail;

  const MealSummary({
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Unknown meal',
      thumbnail: json['strMealThumb'] as String? ?? '',
    );
  }
}

class RecipeStep {
  final String? heading;
  final String text;

  const RecipeStep({this.heading, required this.text});
}

class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String youtubeUrl;
  final List<String> tags;
  final List<Ingredient> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.youtubeUrl,
    required this.tags,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name: name, measure: measure));
      }
    }

    final rawTags = (json['strTags'] as String?) ?? '';
    final tags = rawTags
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Unknown meal',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: (json['strInstructions'] as String? ?? '').trim(),
      thumbnail: json['strMealThumb'] as String? ?? '',
      youtubeUrl: json['strYoutube'] as String? ?? '',
      tags: tags,
      ingredients: ingredients,
    );
  }

  static final RegExp _numberPrefix = RegExp(
    r'^\s*(?:step\s*\d+\s*[.):\-]?|\d+\s*[.):])\s*',
    caseSensitive: false,
  );

  static final RegExp _inlineHeading = RegExp(
    r'^(steps?\s+for\s+[^:]{1,40}):\s*(.*)$',
    caseSensitive: false,
  );

  List<RecipeStep> get steps {
    final result = <RecipeStep>[];
    String? pending;

    void flushPending() {
      final p = pending;
      if (p != null) {
        result.add(RecipeStep(text: p));
        pending = null;
      }
    }

    for (final raw in instructions.split(RegExp(r'\r?\n'))) {
      final line = raw.trim().replaceFirst(_numberPrefix, '').trim();
      if (line.isEmpty) continue;

      final inline = _inlineHeading.firstMatch(line);
      if (inline != null) {
        flushPending();
        final heading = inline.group(1)!.trim();
        final rest = inline.group(2)!.trim();
        if (rest.isEmpty) {
          pending = heading;
        } else {
          result.add(RecipeStep(heading: heading, text: rest));
        }
        continue;
      }

      if (line.endsWith(':') && line.length <= 50) {
        flushPending();
        pending = line.substring(0, line.length - 1).trim();
        continue;
      }

      result.add(RecipeStep(heading: pending, text: line));
      pending = null;
    }

    flushPending();
    return result;
  }
}

class MealCategory {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  const MealCategory({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
      id: json['idCategory'] as String? ?? '',
      name: json['strCategory'] as String? ?? '',
      thumbnail: json['strCategoryThumb'] as String? ?? '',
      description: json['strCategoryDescription'] as String? ?? '',
    );
  }
}
