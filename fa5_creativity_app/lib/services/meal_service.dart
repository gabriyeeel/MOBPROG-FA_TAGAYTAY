import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../config/app_constants.dart';
import '../models/meal.dart';

class MealServiceException implements Exception {
  final String message;
  const MealServiceException(this.message);

  @override
  String toString() => message;
}

class MealService {
  final http.Client _client;

  MealService({http.Client? client}) : _client = client ?? http.Client();

  Uri _uri(String endpoint, [Map<String, String>? params]) {
    return Uri.parse('${ApiConstants.baseUrl}/${ApiConstants.apiKey}/$endpoint')
        .replace(queryParameters: params);
  }

  Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? params,
  ]) async {
    try {
      final response = await _client
          .get(_uri(endpoint, params))
          .timeout(ApiConstants.timeout);

      if (response.statusCode != 200) {
        throw const MealServiceException(AppStrings.serverError);
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const MealServiceException(AppStrings.unknownError);
      }
      return decoded;
    } on MealServiceException {
      rethrow;
    } on SocketException {
      throw const MealServiceException(AppStrings.noInternet);
    } on http.ClientException {
      throw const MealServiceException(AppStrings.noInternet);
    } on TimeoutException {
      throw const MealServiceException(AppStrings.timeoutMessage);
    } on FormatException {
      throw const MealServiceException(AppStrings.serverError);
    } catch (_) {
      throw const MealServiceException(AppStrings.unknownError);
    }
  }

  List<Map<String, dynamic>> _mealList(Map<String, dynamic> json) {
    final meals = json['meals'];
    if (meals is! List) return [];
    return meals.whereType<Map<String, dynamic>>().toList();
  }

  Future<List<MealSummary>> searchByName(String query) async {
    final json = await _get('search.php', {'s': query.trim()});
    return _mealList(json).map(MealSummary.fromJson).toList();
  }

  Future<List<MealCategory>> fetchCategories() async {
    final json = await _get('categories.php');
    final categories = json['categories'];
    if (categories is! List) return [];
    return categories
        .whereType<Map<String, dynamic>>()
        .map(MealCategory.fromJson)
        .toList();
  }

  Future<List<MealSummary>> filterByCategory(String category) async {
    final json = await _get('filter.php', {'c': category});
    return _mealList(json).map(MealSummary.fromJson).toList();
  }

  Future<Meal?> getMealDetails(String id) async {
    final json = await _get('lookup.php', {'i': id});
    final list = _mealList(json);
    return list.isEmpty ? null : Meal.fromJson(list.first);
  }

  Future<Meal?> getRandomMeal() async {
    final json = await _get('random.php');
    final list = _mealList(json);
    return list.isEmpty ? null : Meal.fromJson(list.first);
  }
}
