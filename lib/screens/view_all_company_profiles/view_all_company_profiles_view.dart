import 'package:flutter/material.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/screens/view_all_company_profiles/view_all_company_profiles_viewModel.dart';
import 'package:stacked/stacked.dart';

class ViewAllCompanyProfilesView extends StatelessWidget {
  const ViewAllCompanyProfilesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewAllCompanyProfilesViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(),
          body: Column(
            children: [
              Flexible(
                child: FutureBuilder<List<ProfileAll>>(
                  future: ProfileRepository().getEmployeeProfiles(
                      GlobalizationEmployee.employee!.company_id),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          ProfileAll profile = snapshot.data![index];
                          return ListTile(
                            title: Text(profile.overview!.name ?? 'No Name'),
                            subtitle: Text(
                                profile.profile!.jobTitle ?? 'No Job Title'),
                          );
                        },
                      );
                    } else {
                      return Center(child: Text('No profiles found.'));
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
