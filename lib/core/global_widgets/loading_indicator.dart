import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width: 100,
        height: 100,
        child: Center(
          child: Lottie.asset(
            'assets/json/LoadingIndicatorJson.json',
            width: 100,
            height: 200,
          ),
        ),
      ),
    );
  }
}
