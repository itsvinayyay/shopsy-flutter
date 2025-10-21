import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';

/// Repository responsible for loading shoe product data.
///
/// Fetches products from a local JSON file and parses them into
/// [ShoeProductModel] objects. Implements a singleton pattern
/// to ensure a single instance throughout the app.
class HomeRepository {
  static HomeRepository? _instance;

  /// Private constructor for singleton implementation.
  HomeRepository._();

  /// Factory constructor that returns the singleton instance of [HomeRepository].
  ///
  /// If no instance exists yet, it creates one.
  factory HomeRepository() {
    _instance ??= HomeRepository._();
    return _instance!;
  }

  /// Loads the list of shoe products from the local JSON file.
  ///
  /// Reads `lib/constants/shoe_products.json` from the app assets,
  /// decodes the JSON, and maps it into a list of [ShoeProductModel].
  ///
  /// Throws an exception if loading or parsing fails.
  Future<List<ShoeProductModel>> loadProducts() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'lib/constants/shoe_products.json',
      );
      final List<dynamic> jsonResponse = json.decode(jsonString);
      return jsonResponse
          .map((data) => ShoeProductModel.fromJson(data))
          .toList();
    } catch (e) {
      log("Exception occurred while loading products. (From Home Repository)");
      rethrow;
    }
  }
}
