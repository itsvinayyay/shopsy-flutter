import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:shopsy_pocketfm/core/routes/generated_routes.dart';
import 'package:shopsy_pocketfm/core/themes/light_theme.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/cart_cubit/cart_cubit.dart';
import 'package:shopsy_pocketfm/modules/home/cubits/product_cubit/product_cubit.dart';
import 'package:shopsy_pocketfm/modules/home/presentation/home_screen.dart';
import 'package:shopsy_pocketfm/services/hive_local_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await HiveLocalService.initializeHiveLocal();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductCubit()),
        BlocProvider(create: (context) => CartCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: lightTheme,
      debugShowCheckedModeBanner: false,
      title: 'the Shopsy store',
      home: const HomeScreen(),
      onGenerateRoute: GeneratedRoutes.generateRoutes,
    );
  }
}
