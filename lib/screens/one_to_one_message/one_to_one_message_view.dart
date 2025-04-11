import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/chat_model.dart';
import 'package:hrflex/screens/one_to_one_message/one_to_one_message_viewModel.dart';
import 'package:hrflex/services/chat_socket_service.dart';
import 'package:stacked/stacked.dart';

class OneToOneMessageView extends StatelessWidget {
  Empoloyee receiver;
  OneToOneMessageView(this.receiver, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OneToOneMessageViewmodel(ChatSocketService()),
      onViewModelReady: (viewModel) =>
          viewModel.connectUser(GlobalizationEmployee.employee?.id  ?? ""),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child:
                  CommonWidgets().appBar(context, receiver.employeeName, true)),
          body: Column(
            children: [
              Container(
                width: 100,
                height: 60,
                decoration: BoxDecoration(
                    color: primaryLinear1,
                    borderRadius: BorderRadius.circular(24)),
              ),
            ],
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Container(
            decoration:
                BoxDecoration(boxShadow: [CommonWidgets().shadowBorder()]),
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: TextField(
              controller: viewModel.msgController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                hintText: "Type Message",
                hintStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Urbanist",
                ),
                filled: true,
                fillColor: Color.fromRGBO(250, 250, 250, 1),
                prefixIcon: const Icon(
                  Icons.sentiment_satisfied_alt_sharp,
                  color: Color.fromRGBO(158, 158, 158, 1),
                ),
                suffixIcon: SizedBox(
                  width: 70,
                  child: viewModel.isFocus == false
                      ? Row(
                          children: [
                            SvgPicture.asset("assets/svg/document.svg"),
                            SizedBox(width: width * 0.04),
                            SvgPicture.asset("assets/svg/camera.svg")
                          ],
                        )
                      : Container(
                          padding: const EdgeInsets.all(10),
                          child: InkWell(
                              onTap: () {
                                viewModel.sendMessage(
                                    GlobalizationEmployee.employee?.id ?? "",
                                    receiver.id ?? "",
                                    viewModel.msgController.text);
                                viewModel.isFocus = false;
                                viewModel.notifyListeners();
                              },
                              child: SvgPicture.asset("assets/svg/send.svg"))),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(16),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(16),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(16),
                ),
                errorStyle:
                    const TextStyle(fontFamily: "Urbanist", color: Colors.red),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  viewModel.isFocus = true;
                } else {
                  viewModel.isFocus = false;
                }
                viewModel.notifyListeners();
              },
            ),
          ),
        );
      },
    );
  }
}
