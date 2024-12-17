import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/company_info_screen/company_info_viewModel.dart';
import 'package:stacked/stacked.dart';
import 'package:country_picker/country_picker.dart';

class CompanyInfoView extends StatelessWidget {
  const CompanyInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CompanyInfoViewmodel(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child:
                  CommonWidgets().titleAppBar(context, "Company Information")),
          body: SafeArea(
            child: Form(
              key: viewModel.formKey,
              child: Column(
                children: [
                  // Company Name
                  CommonWidgets().Input(
                      icon: "Profile.svg",
                      height: height,
                      width: width,
                      fun: viewModel.companyNameValidator,
                      controller: viewModel.companyText,
                      hintText: "Company Name",
                      keyboardType: TextInputType.emailAddress,
                      verticalPadding: 18),
                  SizedBox(height: height * 0.03),

                  // Industry
                  Container(
                    height: height * 0.08,
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    decoration: BoxDecoration(
                        color: searchBar,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200)),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              width: double.infinity,
                              height: height * 0.4,
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    const SizedBox(height: 10),
                                    CommonWidgets().text(
                                        text: "Industry",
                                        fontSize: 24,
                                        fontweight: FontWeight.w600,
                                        color: primaryLinear2),
                                    Divider(
                                      color: Colors.grey.shade300,
                                      endIndent: width * 0.06,
                                      indent: width * 0.06,
                                    ),
                                    ...List.generate(
                                      viewModel.industries.length,
                                      (index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10.0),
                                          child: InkWell(
                                            onTap: () {
                                              viewModel.industrySelected(
                                                  context,
                                                  viewModel.industries[index]);
                                            },
                                            child: CommonWidgets().text(
                                                text:
                                                    viewModel.industries[index],
                                                fontSize: 16,
                                                fontweight: FontWeight.w500,
                                                color: Colors.black),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Text(
                                viewModel.selectedIndustry == null
                                    ? "Industry"
                                    : viewModel.selectedIndustry!,
                                style: const TextStyle(
                                    fontFamily: "Urbanist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
                            child:
                                SvgPicture.asset("assets/svg/arrow_down.svg"),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),

                  // Date
                  Container(
                    height: height * 0.08,
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    decoration: BoxDecoration(
                        color: searchBar,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200)),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        viewModel.selectDate(context);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Text(
                                viewModel.startingDate == null
                                    ? "Company starting date"
                                    : viewModel.startingDate.toString(),
                                style: const TextStyle(
                                    fontFamily: "Urbanist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
                            child: SvgPicture.asset("assets/svg/calender.svg"),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  // Country code
                  Container(
                    height: height * 0.08,
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    decoration: BoxDecoration(
                        color: searchBar,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200)),
                    child: InkWell(
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          onSelect: (Country country) {
                            viewModel.country = country.name.toString();
                            viewModel.notifyListeners();
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(viewModel.country ?? "Select Country",
                                style: const TextStyle(
                                    fontFamily: "Urbanist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600)),
                            SvgPicture.asset("assets/svg/arrow_down.svg"),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(bottom: height * 0.02),
            child: CommonWidgets().PrimaryButton(
              height * 0.065,
              width,
              "Continue",
              primaryBtnColor,
              Colors.white,
              () async {
                final isValidated = viewModel.formKey.currentState!.validate();
                if (isValidated) {
                  if (viewModel.selectedIndustry == null) {
                    CommonWidgets()
                        .snackBar("Select Company Industry", context);
                  } else if (viewModel.startingDate == null) {
                    CommonWidgets()
                        .snackBar("Select Company Starting Date", context);
                  } else if (viewModel.country == null) {
                    CommonWidgets()
                        .snackBar("Select Country of registration", context);
                  } else {
                    viewModel.continueFun(context);
                  }
                }
              },
            ),
          ),
        );
      },
    );
  }
}
