import 'package:docapplication/core/helpers/constants.dart';
import 'package:docapplication/core/helpers/shared_pref_helper.dart';
import 'package:docapplication/core/networking/dio_factory.dart';
import 'package:docapplication/features/login/data/erpos/login_repo.dart';
import 'package:docapplication/features/login/data/models/login_request_body.dart';
import 'package:docapplication/features/login/logic/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  LoginCubit(this._loginRepo) : super(const LoginState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void emitLoginState() async {
    emit(const LoginState.loading());
    final response = await _loginRepo.login(
      LoginRequestBody(
        email: emailController.text,
        password: passwordController.text,
      ),
    );

    response.when(
      success: (loginResponse) async {
        await saveUserToken(loginResponse.userData!.token.toString());
        emit(LoginState.success(loginResponse));
      },
      failure: (error) {
        emit(LoginState.error(error: error.apiErrorModel.message ?? ""));
      },
    );
  }

  Future<void> saveUserToken(String token) async {
    await SharedPrefHelper.setSecuredString(
      SharedPreferencesKeys.userToken,
      token,
    );
    DioFactory.setTokenIntoHeaderAfterLogin(token);
  }
}
