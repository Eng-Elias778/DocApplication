import 'package:docapplication/core/theming/styles.dart';
import 'package:flutter/material.dart';

class DoctorsSeeAll extends StatelessWidget {
  const DoctorsSeeAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Recommendation Doctor',
          style: AppTextStyles.font15DarkBlueMedium,
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            // Action for "See All"
          },
          child: Text('See All', style: AppTextStyles.font12BlueRegular),
        ),
      ],
    );
  }
}
