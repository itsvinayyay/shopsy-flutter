import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_states.dart';
import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';
import 'package:shopsy_pocketfm/modules/home/data/repository/home_repository.dart';
import 'package:shopsy_pocketfm/services/hive_local_service.dart';

/// Cubit responsible for managing the shopping cart state.
///
/// Handles adding, removing, and clearing cart products, as well as
/// calculating total cart value. Integrates with [HiveLocalService]
/// to persist cart product IDs locally.
class CartCubit extends Cubit<CartStates> {
  /// Initializes the [CartCubit] and loads the cart from local storage.
  CartCubit() : super(CartInitialState()) {
    loadCart();
  }

  /// Hive service instance for persisting cart data locally.
  final HiveLocalService _hiveLocalService = HiveLocalService.instance;

  /// Repository used to fetch product details.
  final HomeRepository _homeRepository = HomeRepository();

  /// Cached list of all available products.
  late final List<ShoeProductModel> totalProducts;

  /// Loads all products from Hive and repository, then emits updated cart state.
  ///
  /// Emits [CartLoadingState] during loading and
  /// [CartUpdatedState] or [CartErrorState] depending on success/failure.
  Future<void> loadCart() async {
    emit(CartLoadingState(state.totalAmount, state.products));

    try {
      final List<String> productIds = _hiveLocalService.getCartItems();
      totalProducts = await _homeRepository.loadProducts();
      final List<ShoeProductModel> cartProducts = _getCartProducts(
        totalProducts,
        productIds,
      );

      final totalAmount = _calculateTotal(cartProducts);
      emit(CartUpdatedState(totalAmount, cartProducts));
    } catch (e) {
      emit(CartErrorState(e.toString(), state.totalAmount, state.products));
    }
  }

  /// Adds a product ID to the cart and emits updated state.
  ///
  /// [productId] is the ID of the product to add. If the product already exists,
  /// it is not added again. Updates both UI and local storage.
  Future<void> addCartProduct(String productId) async {
    emit(CartLoadingState(state.totalAmount, state.products));

    try {
      final List<String> currentIds = _hiveLocalService.getCartItems();

      if (!currentIds.contains(productId)) {
        currentIds.add(productId);
        await _hiveLocalService.saveCartItems(currentIds);
      }

      final cartProducts = _getCartProducts(totalProducts, currentIds);
      final totalAmount = _calculateTotal(cartProducts);

      emit(CartUpdatedState(totalAmount, cartProducts));
    } catch (e) {
      emit(CartErrorState(e.toString(), state.totalAmount, state.products));
    }
  }

  /// Removes a product from the cart by its ID and emits updated state.
  ///
  /// Updates the UI immediately and then persists the change in Hive.
  /// [productId] is the ID of the product to remove.
  Future<void> removeCartProduct(String productId) async {
    // Immediately update UI to remove the item
    final updatedProducts = List<ShoeProductModel>.from(state.products)
      ..removeWhere((p) => p.id.toString() == productId);

    emit(CartUpdatedState(_calculateTotal(updatedProducts), updatedProducts));

    try {
      final List<String> currentIds = _hiveLocalService.getCartItems();
      currentIds.remove(productId);
      await _hiveLocalService.saveCartItems(currentIds);
    } catch (e) {
      emit(CartErrorState(e.toString(), state.totalAmount, state.products));
    }
  }

  /// Clears all products from the cart and emits an empty cart state.
  ///
  /// Updates the UI immediately and then clears the Hive storage.
  Future<void> removeAllCartProducts() async {
    // Immediately update UI (empty cart)
    emit(const CartUpdatedState(0, []));

    try {
      await _hiveLocalService.clearCart();
    } catch (e) {
      emit(CartErrorState(e.toString(), state.totalAmount, state.products));
    }
  }

  /// Checks if a product with the given [productId] exists in the cart.
  ///
  /// Returns `true` if present, `false` otherwise.
  bool productInCart(String productId) {
    final List<String> currentIds = _hiveLocalService.getCartItems();
    return currentIds.contains(productId);
  }

  /// Calculates the total price of the cart based on the provided products.
  ///
  /// Currently uses a simple sum of [ShoeProductModel.price] values.
  /// Replace with real pricing logic if needed.
  int _calculateTotal(List<ShoeProductModel> productIds) {
    int totalAmount = 0;
    for (var product in productIds) {
      totalAmount += product.price ?? 0;
    }
    return totalAmount;
  }

  /// Filters [totalProducts] to return only those present in [ids].
  ///
  /// [ids] is a list of product IDs to include in the returned list.
  List<ShoeProductModel> _getCartProducts(
    List<ShoeProductModel> totalProducts,
    List<String> ids,
  ) {
    final filtered =
        totalProducts.where((p) => ids.contains(p.id.toString())).toList();
    return filtered;
  }
}
