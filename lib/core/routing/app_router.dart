import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:trust_task/core/di/service_locator.dart';
import 'package:trust_task/features/cart/presentation/screens/cart_screen.dart';
import 'package:trust_task/features/categories/presentation/screen/home_screen.dart';
import 'package:trust_task/features/products/presentation/cubit/product_details_cubit.dart';
import 'package:trust_task/features/products/presentation/screens/product_details_screen.dart';

class AppRouter {
  static const kHome = '/';
  static const kProductDetails = '/productDetails';
  static const kCart = '/cart';

  static final router = GoRouter(
    initialLocation: kHome,
    routes: [
      GoRoute(path: kHome, builder: (context, state) => const HomeScreen()),

      GoRoute(
        path: kProductDetails,
        builder: (context, state) {
          final productId = state.extra as int;
          return BlocProvider(
            create: (context) =>
                sl<ProductDetailsCubit>()..getProductDetailsAll(productId),
            child: ProductDetailsScreen(productId: productId),
          );
        },
      ),

      GoRoute(path: kCart, builder: (context, state) => const CartScreen()),
    ],
  );
}
