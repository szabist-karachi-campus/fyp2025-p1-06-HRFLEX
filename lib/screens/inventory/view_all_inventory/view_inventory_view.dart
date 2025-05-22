import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inventory/view_all_inventory/view_inventory_viewModel.dart';
import 'package:stacked/stacked.dart';

class ViewInventoryView extends StatelessWidget {
  const ViewInventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    double paddingHeight = MediaQuery.of(context).padding.top;
    CommonWidgets commonWidgets = CommonWidgets();
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ViewInventoryViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: commonWidgets.shadowAppBar(context, "View Inventory")),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: height * 0.02),
                  height: height * 0.15,
                  width: width,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [commonWidgets.shadowBorder()],
                      borderRadius:
                          const BorderRadius.all(Radius.circular(16))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: height * 0.08,
                        width: width * 0.2,
                        margin: EdgeInsets.only(
                            left: height * 0.01, top: height * 0.01),
                        decoration: BoxDecoration(
                            boxShadow: [commonWidgets.shadowBorder()],
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.all(Radius.circular(16))),
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.all(height * 0.01),
                            child: SvgPicture.asset(
                              "assets/svg/inventory_category/laptop.svg",
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 10, left: 10),
                        child: commonWidgets.text(
                            text: "Lenova Laptop",
                            fontSize: MediaQuery.maybeTextScalerOf(context)
                                    ?.scale(16) ??
                                16,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
