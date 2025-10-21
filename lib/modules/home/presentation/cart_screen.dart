import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:shopsy_pocketfm/constants/paths.dart';
import 'package:shopsy_pocketfm/core/themes/app_text.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_cubit.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_states.dart';
import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';
import 'package:shopsy_pocketfm/modules/home/widgets/custom_icon_button.dart';
import 'package:shopsy_pocketfm/widgets/custom_snack_bar.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        leading: CustomIconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: AppText('Your Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: BlocBuilder<CartCubit, CartStates>(
                builder: (context, cartState) {
                  if (cartState.products.isEmpty) {
                    return Image.asset('$imgPath/emptyError.gif');
                  }
                  return ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemCount: cartState.products.length,
                    itemBuilder: (context, index) {
                      return CartProductCard(
                        shoeProductModel: cartState.products[index],
                        onDismissed: (direction) {
                          // Perform action only when swiped right-to-left
                          if (direction == DismissDirection.endToStart) {
                            context.read<CartCubit>().removeCartProduct(
                              cartState.products[index].id.toString(),
                            );
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0XFF230E49),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
              child: BlocBuilder<CartCubit, CartStates>(
                builder: (context, cartState) {
                  int subTotal = cartState.totalAmount;
                  int deliveryCharges = cartState.totalAmount == 0 ? 0 : 100;
                  int total = subTotal + deliveryCharges;
                  return SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 40,
                          child: Divider(
                            color: Colors.grey.shade100,
                            thickness: 4,
                          ),
                        ),
                        SizedBox(height: 20),
                        _buildPriceRow(
                          title: 'SubTotal',
                          description: '₹ $subTotal',
                        ),
                        _buildPriceRow(
                          title: 'Delivery Charges',
                          description: '₹ $deliveryCharges',
                        ),
                        Divider(color: Colors.grey.shade400),
                        SizedBox(height: 20),
                        _buildPriceRow(
                          title: 'Payable Amount ',
                          description: '₹ $total',
                        ),
                        SizedBox(height: 10),
                        SwipeButton(
                          enabled: cartState.products.isNotEmpty,
                          height: 65,
                          thumbPadding: const EdgeInsets.all(8),
                          thumb: CircleAvatar(
                            backgroundColor: const Color(0XFFE8E0EF),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Color(0XFF2C1D39),
                            ),
                          ),
                          activeTrackColor: Color(0XFF3A265C),
                          elevationThumb: 2,
                          elevationTrack: 2,
                          child: AppText(
                            "Checkout",
                            type: AppTextType.bodyMedium,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          onSwipe: () async {
                            context
                                .read<CartCubit>()
                                .removeAllCartProducts()
                                .then((_) {
                                  if (context.mounted) {
                                    showOrderSuccessDialog(context);
                                  }
                                });
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Padding _buildPriceRow({required String title, required String description}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            title,
            type: AppTextType.bodyMedium,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
          AppText(
            description,
            type: AppTextType.bodyMedium,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

void showOrderSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // User must tap the button to dismiss
    builder: (context) {
      return Dialog(
        backgroundColor: const Color(0XFF230E49),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.check_circle, color: Colors.green, size: 60),
                  SizedBox(height: 20),

                  Text(
                    "Order Simulation is successful.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 10,
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text(
                  "Okay",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class CartProductCard extends StatelessWidget {
  const CartProductCard({
    super.key,
    required this.shoeProductModel,
    this.onDismissed,
  });

  final ShoeProductModel shoeProductModel;
  final void Function(DismissDirection)? onDismissed;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(shoeProductModel.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.delete_forever, color: Colors.white, size: 50),
            SizedBox(width: 20),
          ],
        ),
      ),
      onDismissed: onDismissed,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(width: 1, color: Color(0XFFF2F2F2)),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0XFFF6EBFA), Color(0XFFE0C2F3)],
                  ),
                ),
                child: Image.asset(
                  shoeProductModel.image!,
                  width: MediaQuery.sizeOf(context).width / 2 - 80,
                ),
              ),

              SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      shoeProductModel.name ?? "Error",
                      type: AppTextType.bodyLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppText(
                      shoeProductModel.brand ?? "Error",
                      type: AppTextType.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(height: 10),
                    AppText(
                      '₹ ${shoeProductModel.price}',
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
            ],
          ),
          SizedBox(height: 15),
          Divider(color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
