import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/PopScreens/skill_popUp/skill_popUp_viewModel.dart';
import 'package:stacked/stacked.dart';

class SkillPopupView extends StatelessWidget {
  const SkillPopupView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
        viewModelBuilder: () => SkillPopupViewmodel(),
        builder: (context, viewModel, child) {
          return Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(
                  child: SingleChildScrollView(
                      // Wrap the entire body in SingleChildScrollView
                      child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: width),
                          child: Container(
                              height: height * 0.3,
                              margin: EdgeInsets.symmetric(
                                  horizontal: width * 0.06),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16)),
                              child: Form(
                                key: viewModel.formKey,
                                child: Column(
                                  children: [
                                    SizedBox(height: height * 0.02),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: width * 0.06),
                                      child: CommonWidgets().Input(
                                          icon: "",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateSkill,
                                          controller: viewModel.skilController,
                                          hintText:
                                              "Skills i.e Devops Engineer",
                                          keyboardType: TextInputType.name,
                                          verticalPadding: height * 0.02),
                                    ),
                                    Spacer(),
                                    CommonWidgets().PrimaryButton(
                                      height * 0.05,
                                      width,
                                      "Add Skill",
                                      primaryLinear2,
                                      Colors.white,
                                      // skillAddFun,
                                      () {
                                        viewModel.addSkill(context);
                                      },
                                    ),
                                    SizedBox(height: height * 0.02),
                                  ],
                                ),
                              ))))));
        });
  }
}
