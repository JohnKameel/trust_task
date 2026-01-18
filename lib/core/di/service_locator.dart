import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:trust_task/core/network/dio_client.dart';
import 'package:trust_task/core/user_data/locale_cubit.dart';
import 'package:trust_task/core/user_data/user_cubit.dart';
import 'package:trust_task/core/user_data/user_repo_impl.dart';
import 'package:trust_task/features/cart/data/datasource/cart_remote_datasource.dart';
import 'package:trust_task/features/cart/data/repos/cart_repo_impl.dart';
import 'package:trust_task/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:trust_task/features/categories/data/datasource/home_remote_datasource.dart';
import 'package:trust_task/features/categories/data/repos/home_repo_impl.dart';
import 'package:trust_task/features/categories/domin/repo/home_repo.dart';
import 'package:trust_task/features/categories/presentation/cubit/home_cubit.dart';
import 'package:trust_task/features/products/data/datasource/product_details_remote_datasource.dart';
import 'package:trust_task/features/products/data/repos/product_details_repo_impl.dart';
import 'package:trust_task/features/products/domin/repos/product_details_repo.dart';
import 'package:trust_task/features/products/presentation/cubit/product_details_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<DioService>(
    () => DioService(
      dio: sl<Dio>(),
      username: 'testapp',
      password: '5S0Q YjyH 4s3G elpe 5F8v u8as',
    ),
  );

  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl<DioService>()),
  );

  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeRemoteDataSource>()),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl<DioService>()),
  );

  sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(sl()));

  // Cubit
  sl.registerFactory(() => HomeCubit(sl<HomeRepository>()));

  sl.registerFactory(() => ProductDetailsCubit(sl()));

  sl.registerFactory(() => UserCubit(sl<UserRepository>()));

  sl.registerFactory(() => CartCubit(sl<CartRepository>()));

  sl.registerLazySingleton(() => LocaleCubit());
}
