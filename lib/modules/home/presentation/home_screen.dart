import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shopsy_pocketfm/constants/paths.dart';
import 'package:shopsy_pocketfm/core/routes/named_routes.dart';
import 'package:shopsy_pocketfm/core/themes/app_text.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_cubit.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_states.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/product_cubit/product_cubit.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/product_cubit/product_states.dart';
import 'package:shopsy_pocketfm/modules/home/data/models/shoe_product_model.dart';
import 'package:shopsy_pocketfm/modules/home/widgets/custom_icon_button.dart';
import 'package:shopsy_pocketfm/modules/home/widgets/minimal_fab_button.dart';
import 'package:shopsy_pocketfm/widgets/custom_snack_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ProductCubit>(context).requestProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('$imgPath/shopsy_title_img.png', width: 200),
                  CustomIconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, Routes.cartScreen);
                    },
                    icon: SvgPicture.asset(
                      '$iconPath/cart_icon.svg',
                      colorFilter: const ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60),
              SizedBox(
                height: 520,
                child: BlocBuilder<ProductCubit, ProductStates>(
                  builder: (context, productState) {
                    if (productState is ProductLoadedState) {
                      return BlocConsumer<CartCubit, CartStates>(
                        listener: (context, state) {
                          if (state is CartErrorState) {
                            CustomSnackbar.show(
                              context: context,
                              message:
                                  'An error occured while adding this item to cart. (${state.message})',
                            );
                          } else if (state is CartUpdatedState) {
                            CustomSnackbar.show(
                              context: context,
                              message: 'Cart Updated Successfully',
                            );
                          }
                        },
                        builder: (context, cartState) {
                          return ListView.builder(
                            itemCount: productState.products.length,
                            scrollDirection: Axis.horizontal,
                            physics: BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              final bool isInCart = context
                                  .read<CartCubit>()
                                  .productInCart(
                                    productState.products[index].id.toString(),
                                  );
                              Widget dynamicAction;
                              // If loading
                              if (cartState is CartLoadingState) {
                                dynamicAction = const SizedBox(
                                  height: 40,
                                  width: 40,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.black,
                                  ),
                                );
                              }

                              // If already in cart — show check icon
                              if (isInCart) {
                                dynamicAction = MinimalFabButton(
                                  icon: Icons.check,
                                  onPressed: () {
                                    CustomSnackbar.show(
                                      context: context,
                                      message: 'Product already in cart',
                                    );
                                  }, // already added
                                  backgroundColor: Colors.green,
                                );
                              } else {
                                // Default case — add button
                                dynamicAction = MinimalFabButton(
                                  icon: Icons.add_shopping_cart_rounded,
                                  onPressed:
                                      () => context
                                          .read<CartCubit>()
                                          .addCartProduct(
                                            productState.products[index].id
                                                .toString(),
                                          ),
                                  backgroundColor: Colors.black,
                                );
                              }

                              return ProductCard(
                                shoeProductModel: productState.products[index],
                                dynamicAction: dynamicAction,
                              );
                            },
                          );
                        },
                      );
                    } else if (productState is ProductErrorState) {
                      return AppText(productState.error);
                    }

                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.shoeProductModel,
    required this.dynamicAction,
  });

  final ShoeProductModel shoeProductModel;
  final Widget dynamicAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: MediaQuery.sizeOf(context).width - 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 3, color: Color(0XFFF2F2F2)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0XFFF6EBFA), Color(0XFFE0C2F3)],
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      margin: EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Expanded(flex: 3, child: Image.asset(shoeProductModel.image!)),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: AppText(
                    shoeProductModel.name ?? "Error",
                    type: AppTextType.headlineSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        '₹ ${shoeProductModel.price}',
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 10),
                      dynamicAction,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
