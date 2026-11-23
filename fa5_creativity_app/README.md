# PantryHub

PantryHub is a simple recipe discovery app that helps users explore different meals and find recipes they can try at home. Users can search for recipes, browse food categories, view ingredients and cooking instructions, and discover random recipes.

## API Used

**TheMealDB API**

TheMealDB is a free recipe API that provides meal information, including recipe names, images, ingredients, categories, and cooking instructions.

- API Website: https://www.themealdb.com/
- API Documentation: https://www.themealdb.com/api.php
- API Base URL: https://www.themealdb.com/api/json/v1/1/

## API Key

PantryHub uses the test API key `1` provided by TheMealDB.

- Key Source: TheMealDB API documentation
- File Location: `lib/config/app_constants.dart`
- Constant: `ApiConstants.apiKey`

## Technologies Used

- Flutter
- Dart
- HTTP package
- TheMealDB API
