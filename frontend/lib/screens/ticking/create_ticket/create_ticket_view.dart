import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/ticking/create_ticket/create_ticket_viewModel.dart';
import 'package:stacked/stacked.dart';

class CreateTicketView extends StatelessWidget {
  String? role;
  CreateTicketView(this.role, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () =>
          CreateTicketViewmodel(context, role ?? "employee"),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                preferredSize: Size(width, appBarHeight),
                child: CommonWidgets().appBar(context, "Raise Ticket", true),
              ),
              body: SingleChildScrollView(
                // padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: viewModel.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: CommonWidgets().Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: viewModel.validateText,
                          controller: viewModel.titleController,
                          hintText: "Title",
                          keyboardType: TextInputType.text,
                          verticalPadding: 18,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: CommonWidgets().Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: viewModel.validateText,
                          controller: viewModel.descriptionController,
                          hintText: "Description",
                          keyboardType: TextInputType.name,
                          verticalPadding: 18,
                          // maxLines: 4,
                        ),
                      ),
                      const SizedBox(height: 20),
                      CommonWidgets().bottomSheetTextWidget(
                        context,
                        height,
                        width,
                        "Select Category",
                        viewModel.categories,
                        viewModel.selectedCategory ?? "Choose Category",
                        (val) {
                          viewModel.selectedCategory = val;
                          Navigator.pop(context);
                          viewModel.notifyListeners();
                        },
                      ),
                      const SizedBox(height: 20),
                      CommonWidgets().bottomSheetTextWidget(
                        context,
                        height,
                        width,
                        "Select Priority",
                        viewModel.priorities,
                        viewModel.selectedPriority ?? "Choose Priority",
                        (val) {
                          viewModel.selectedPriority = val;
                          Navigator.pop(context);
                          viewModel.notifyListeners();
                        },
                      ),
                      const SizedBox(height: 30),
                      CommonWidgets().PrimaryButton(
                        height * 0.06,
                        width,
                        "Submit Ticket",
                        primaryBtnColor,
                        Colors.white,
                        () => viewModel.submitTicket(context),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
            if (viewModel.isLoading)
              CommonWidgets().loadingAnimation(height, width),
          ],
        );
      },
    );
  }
}
