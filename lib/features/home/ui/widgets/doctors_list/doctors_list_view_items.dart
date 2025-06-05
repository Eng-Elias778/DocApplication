import 'package:docapplication/core/helpers/spacing.dart';
import 'package:docapplication/core/theming/colors.dart';
import 'package:docapplication/core/theming/styles.dart';
import 'package:docapplication/features/home/data/models/specializations_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListViewItems extends StatelessWidget {
  final Doctors? doctorsModel;
  const DoctorsListViewItems({super.key, this.doctorsModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              color: ColorsManager.moreLighterGray,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Image.asset(
              "assets/images/doctor.png",
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
            ),
          ),
          horizontalSpace(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorsModel?.name ?? 'Doctor Name',
                  style: AppTextStyles.font18DarkBlueBold,
                  overflow: TextOverflow.ellipsis,
                ),
                verticalSpace(5),
                Text(
                  doctorsModel?.phone ?? "Phone Number",
                  style: AppTextStyles.font12GrayMedium,
                ),
                verticalSpace(5),
                Text(
                  doctorsModel?.email ?? "Email Address",
                  style: AppTextStyles.font12GrayMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
