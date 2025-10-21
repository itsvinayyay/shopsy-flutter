import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shopsy_pocketfm/core/routes/named_routes.dart';
import 'package:shopsy_pocketfm/modules/home/presentation/cart_screen.dart';
import 'package:shopsy_pocketfm/modules/home/presentation/home_screen.dart';

class GeneratedRoutes {
  static Route generateRoutes(RouteSettings routeSettings) {
    log("Navigating to route!!! =>>> ${routeSettings.name}");

    switch (routeSettings.name) {
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (context) => const HomeScreen());

      case Routes.cartScreen:
        return MaterialPageRoute(builder: (context) => const CartScreen());
      default:
        return MaterialPageRoute(builder: (context) => const ErrorScreen());
    }
  }
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Text(
          "This route is not in existence. Please check the Debug console!",
        ),
      ),
    );
  }
}
