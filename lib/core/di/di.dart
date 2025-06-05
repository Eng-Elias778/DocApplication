import 'package:dio/dio.dart';
import 'package:docapplication/core/networking/api_service.dart';
import 'package:docapplication/core/networking/dio_factory.dart';
import 'package:docapplication/features/home/data/apis/home_api_service.dart';
import 'package:docapplication/features/home/data/repo/home_repo.dart';
import 'package:docapplication/features/login/data/erpos/login_repo.dart';
import 'package:docapplication/features/login/logic/cubit/login_cubit.dart';
import 'package:docapplication/features/signup/data/repo/sign_up_repo.dart';
import 'package:docapplication/features/signup/logic/cubit/sign_up_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  // Login DI
  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));

  // SignUp DI
  getIt.registerLazySingleton<SignupRepo>(() => SignupRepo(getIt()));
  getIt.registerFactory<SignupCubit>(() => SignupCubit(getIt()));

  // SignUp DI
  getIt.registerLazySingleton<HomeApiService>(() => HomeApiService(dio));
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt()));
  // getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt()));
}
