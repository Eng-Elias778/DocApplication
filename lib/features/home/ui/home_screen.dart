import 'package:docapplication/core/helpers/spacing.dart';
import 'package:docapplication/features/home/ui/widgets/doctors_list/doctors_bloc_builder.dart';
import 'package:docapplication/features/home/ui/widgets/doctors_blue_container.dart';
import 'package:docapplication/features/home/ui/widgets/doctors_specialty_see_all.dart';
import 'package:docapplication/features/home/ui/widgets/home_top_bar.dart';
import 'package:docapplication/features/home/ui/widgets/specializations_list/specializations_bloc_builder.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeTopBar(),
              DoctorsBlueContainer(),
              verticalSpace(8),
              DoctorsSpecialtySeeAll(),
              verticalSpace(8),
              SpecializationsBlocBuilder(),
              verticalSpace(8),
              DoctorsBlocBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
