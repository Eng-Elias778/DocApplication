import 'package:docapplication/core/di/di.dart';
import 'package:docapplication/core/routing/routes.dart';
import 'package:docapplication/features/home/logic/cubit/home_cubit.dart';
import 'package:docapplication/features/home/ui/home_screen.dart';
import 'package:docapplication/features/login/logic/cubit/login_cubit.dart';
import 'package:docapplication/features/login/ui/login_screen.dart';
import 'package:docapplication/features/onboarding/ui/onboarding_screen.dart';
import 'package:docapplication/features/signup/logic/cubit/sign_up_cubit.dart';
import 'package:docapplication/features/signup/ui/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The AppRouter class is responsible for managing the application's routing.
class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return MaterialPageRoute(
          builder: (context) => const OnboardingScreen(),
        );
      case Routes.homeScreen:
        return MaterialPageRoute(
          builder:
              (context) => BlocProvider(
                create: (context) => HomeCubit(getIt())..getSpecializations(),
                child: const HomeScreen(),
              ),
        );
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => getIt<LoginCubit>(),
                child: const LoginScreen(),
              ),
        );
      case Routes.signUpScreen:
        return MaterialPageRoute(
          builder:
              (context) => BlocProvider(
                create: (context) => getIt<SignupCubit>(),
                child: const SignupScreen(),
              ),
        );
      default:
        return MaterialPageRoute(
          builder:
              (context) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
        );
    }
  }
}
