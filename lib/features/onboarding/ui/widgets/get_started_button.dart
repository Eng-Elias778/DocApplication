import 'package:docapplication/core/helpers/extentions.dart';
import 'package:docapplication/core/theming/colors.dart';
import 'package:docapplication/core/theming/styles.dart';
import 'package:flutter/material.dart';

class GetStartedButton extends StatelessWidget {
  const GetStartedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: (){
        context.pushNamed("/loginScreen");
      },
      style: TextButton.styleFrom(
        backgroundColor: ColorsManager.mainBlue,
        minimumSize: Size(400, 48), 
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
      ),
    ), child: Text("Get Started",
      style: AppTextStyles.font16WhiteSemiBold,
    ),);
  }
}