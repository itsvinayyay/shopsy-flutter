import 'package:hive/hive.dart';

/// A singleton service to manage local cart storage using Hive.
///
/// This class provides methods to store, retrieve, add, remove, and clear
/// product IDs for the shopping cart in a Hive box. All cart data is
/// stored as a list of string product IDs.
class HiveLocalService {
  /// Singleton instance of [HiveLocalService].
  static HiveLocalService? _instance;

  /// The Hive box used for storing cart data.
  late final Box _box;

  /// Private constructor to enforce singleton pattern.
  HiveLocalService._();

  /// Initializes the HiveLocalService and opens the Hive box.
  ///
  /// Must be called before accessing [instance].
  static Future<void> initializeHiveLocal() async {
    final service = HiveLocalService._();
    service._box = await Hive.openBox('cartBox');
    _instance = service;
  }

  /// Returns the singleton instance of [HiveLocalService].
  ///
  /// Throws an [Exception] if [initializeHiveLocal] has not been called yet.
  static HiveLocalService get instance {
    if (_instance == null) {
      throw Exception(
        "HiveLocalService not initialized. Call initializeHiveLocal() first.",
      );
    }
    return _instance!;
  }

  /// Key used for storing cart product IDs in the Hive box.
  static const _key = 'cartProductIds';

  /// Saves the entire list of cart product IDs to Hive.
  ///
  /// [productIds] is a list of strings representing product IDs.
  Future<void> saveCartItems(List<String> productIds) async {
    await _box.put(_key, productIds);
  }

  /// Retrieves the list of product IDs stored in the cart.
  ///
  /// Returns an empty list if no cart data is found.
  List<String> getCartItems() {
    return _box.get(_key, defaultValue: <String>[])!.cast<String>();
  }

  /// Adds a single product ID to the cart.
  ///
  /// [productId] is the ID of the product to add. If the product is
  /// already in the cart, it will not be added again.
  Future<void> addToCart(String productId) async {
    final current = getCartItems();
    if (!current.contains(productId)) {
      current.add(productId);
      await saveCartItems(current);
    }
  }

  /// Removes a product ID from the cart.
  ///
  /// [productId] is the ID of the product to remove. If the product
  /// is not in the cart, this operation does nothing.
  Future<void> removeFromCart(String productId) async {
    final current = getCartItems();
    current.remove(productId);
    await saveCartItems(current);
  }

  /// Clears the entire cart.
  ///
  /// Removes all product IDs from the Hive box.
  Future<void> clearCart() async {
    await _box.delete(_key);
  }

  /// Checks if a product exists in the cart.
  ///
  /// Returns `true` if [productId] exists in the cart, otherwise `false`.
  bool isInCart(String productId) {
    return getCartItems().contains(productId);
  }
}
