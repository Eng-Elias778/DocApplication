import 'package:docapplication/app.dart';
import 'package:docapplication/core/di/di.dart';
import 'package:docapplication/core/helpers/constants.dart';
import 'package:docapplication/core/helpers/extentions.dart';
import 'package:docapplication/core/helpers/shared_pref_helper.dart';
import 'package:docapplication/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await checkIfLoggedIn();
  setupGetIt();
  runApp(App(appRouter: AppRouter()));
}

checkIfLoggedIn() async {
  String? userToken = await SharedPrefHelper.getSecuredString(
    SharedPreferencesKeys.userToken,
  );
  if (!userToken.isNullOrEmpty()) {
    isLoggedIn = true;
  } else {
    isLoggedIn = false;
  }
}
