import 'package:docapplication/features/home/data/models/specializations_response_model.dart';
import 'package:docapplication/features/home/ui/widgets/doctors_list/doctors_list_view_items.dart';
import 'package:docapplication/features/home/ui/widgets/doctors_list/doctors_see_all.dart';
import 'package:flutter/material.dart';

class DoctorsListView extends StatelessWidget {
  final List<Doctors?> doctorsList;
  const DoctorsListView({super.key, required this.doctorsList});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            DoctorsSeeAll(),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: doctorsList.length,
              itemBuilder: (context, index) {
                return DoctorsListViewItems(doctorsModel: doctorsList[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
