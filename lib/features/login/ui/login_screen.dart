import 'package:docapplication/core/global_widgets/app_text_button.dart';
import 'package:docapplication/core/helpers/spacing.dart';
import 'package:docapplication/core/theming/styles.dart';
import 'package:docapplication/features/login/data/models/login_request_body.dart';
import 'package:docapplication/features/login/logic/cubit/login_cubit.dart';
import 'package:docapplication/features/login/ui/widgets/dont_have_account_text.dart';
import 'package:docapplication/features/login/ui/widgets/email_and_password.dart';
import 'package:docapplication/features/login/ui/widgets/login_bloc_listener.dart';
import 'package:docapplication/features/login/ui/widgets/terms_and_conditions_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome Back', style: AppTextStyles.font24BlueBold),
                verticalSpace(8),
                Text(
                  'The app provides widgets where you can write any kind of text. It could be an important note, etc.',
                  style: AppTextStyles.font14GrayRegular,
                ),
                verticalSpace(30),
                const EmailAndPassword(),
                verticalSpace(24),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    "Forget Password",
                    style: AppTextStyles.font13BlueRegular,
                  ),
                ),
                verticalSpace(40),
                AppTextButton(
                  buttonText: 'Login',
                  textStyle: AppTextStyles.font16WhiteSemiBold,
                  onPressed: () {
                    validateThenDoLogin(context);
                  },
                ),
                verticalSpace(8),
                const TermsAndConditionsText(),
                verticalSpace(60),
                Center(child: DontHaveAccountText()),
                const LoginBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().emitLoginState();
    }
  }
}
