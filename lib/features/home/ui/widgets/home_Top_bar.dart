import 'package:docapplication/core/helpers/spacing.dart';
import 'package:docapplication/core/theming/colors.dart';
import 'package:docapplication/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi, Conan!', style: AppTextStyles.font18DarkBlueBold),
            verticalSpace(8.h),
            Text('How Are You Today?', style: AppTextStyles.font14GrayRegular),
          ],
        ),
        const Spacer(),
        CircleAvatar(
          radius: 24.r,
          backgroundColor: ColorsManager.moreLighterGray,
          child: SvgPicture.asset('assets/svgs/notifications.svg'),
        ),
      ],
    );
  }
}
