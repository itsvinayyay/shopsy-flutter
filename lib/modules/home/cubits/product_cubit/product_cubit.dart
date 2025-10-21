import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/product_cubit/product_states.dart';
import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';
import 'package:shopsy_pocketfm/modules/home/data/repository/home_repository.dart';

/// Cubit responsible for managing the product list state.
///
/// Handles loading products from the [HomeRepository] and emits
/// appropriate states based on success or failure.
class ProductCubit extends Cubit<ProductStates> {
  /// Initializes the [ProductCubit] with the initial state.
  ProductCubit() : super(ProductInitialState());

  /// Repository used to fetch product data.
  final HomeRepository _homeRepository = HomeRepository();

  /// Requests the list of products from the repository and updates the state.
  ///
  /// Emits [ProductLoadingState] while fetching products.
  /// On success, emits [ProductLoadedState] with the retrieved list.
  /// On failure, emits [ProductErrorState] with the error message.
  Future<void> requestProducts() async {
    emit(ProductLoadingState());
    try {
      final List<ShoeProductModel> products = await _homeRepository.loadProducts();
      emit(ProductLoadedState(products));
    } catch (e) {
      emit(ProductErrorState(error: e.toString()));
    }
  }
}
