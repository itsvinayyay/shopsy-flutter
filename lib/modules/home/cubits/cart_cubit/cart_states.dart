import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';

abstract class CartStates {
  final int totalAmount;
  final List<ShoeProductModel> products;

  const CartStates(this.totalAmount, this.products);
}

/// Initial state — when no operation has started yet
class CartInitialState extends CartStates {
  const CartInitialState() : super(0, const []);
}

/// Loading state — when cart is being read, updated, or written
class CartLoadingState extends CartStates {
  const CartLoadingState(super.totalAmount, super.products);
}

/// Updated state — when the cart data has been successfully modified
class CartUpdatedState extends CartStates {
  const CartUpdatedState(super.totalAmount, super.products);
}

/// Error state — when something goes wrong (Hive read/write failure, etc.)
class CartErrorState extends CartStates {
  final String message;

  const CartErrorState(this.message, int totalAmount, List<ShoeProductModel> products)
      : super(totalAmount, products);
}
