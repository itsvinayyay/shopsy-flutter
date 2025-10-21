import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';

/// Base class for all product-related states in the [ProductCubit].
abstract class ProductStates {}

/// Initial state of the product cubit before any action is performed.
class ProductInitialState extends ProductStates {}

/// State emitted when products are being loaded from the repository.
class ProductLoadingState extends ProductStates {}

/// State emitted when products have been successfully loaded.
///
/// Contains the list of retrieved [ShoeProductModel] objects.
class ProductLoadedState extends ProductStates {
  /// List of loaded products.
  final List<ShoeProductModel> products;

  /// Creates a [ProductLoadedState] with the given [products].
  ProductLoadedState(this.products);
}

/// State emitted when an error occurs while loading products.
///
/// Contains the error message describing the failure.
class ProductErrorState extends ProductStates {
  /// Error message describing the failure.
  final String error;

  /// Creates a [ProductErrorState] with the given [error] message.
  ProductErrorState({required this.error});
}
