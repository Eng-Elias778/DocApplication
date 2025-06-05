import 'package:docapplication/core/helpers/spacing.dart';
import 'package:docapplication/core/theming/colors.dart' show ColorsManager;
import 'package:docapplication/core/theming/styles.dart';
import 'package:docapplication/features/home/data/models/specializations_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SpecialtyListViewItem extends StatelessWidget {
  final SpecializationsData? specializationData;
  final int itemIndex;
  final int selectedIndex;
  const SpecialtyListViewItem({
    super.key,
    this.specializationData,
    required this.itemIndex,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: itemIndex == 0 ? 0 : 24.w),
      child: Column(
        children: [
          itemIndex == selectedIndex
              ? Container(
                decoration: BoxDecoration(
                  border: Border.all(color: ColorsManager.darkBlue),
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: 28.r,
                  backgroundColor: ColorsManager.lightBlue,
                  child: SvgPicture.asset(
                    "assets/svgs/general_speciality.svg",
                    width: 42.w,
                    height: 42.h,
                  ),
                ),
              )
              : CircleAvatar(
                radius: 28.r,
                backgroundColor: ColorsManager.lightBlue,
                child: SvgPicture.asset(
                  "assets/svgs/general_speciality.svg",
                  width: 40.w,
                  height: 40.h,
                ),
              ),
          verticalSpace(8.h),
          Text(
            specializationData?.name ?? 'Specialization ',
            style:
                itemIndex == selectedIndex
                    ? AppTextStyles.font14DarkBlueBold
                    : AppTextStyles.font12DarkBlueRegular,
          ),
        ],
      ),
    );
  }
}
