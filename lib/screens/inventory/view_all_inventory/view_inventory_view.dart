import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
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
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewInventoryViewmodel(context),
      onViewModelReady: (viewModel) => viewModel.init(),
      builder: (context, viewModel, child) {
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 15,
              shadowColor: Colors.grey.withOpacity(0.1),
              surfaceTintColor: Colors.white,
              leading: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.black,
                ),
              ),
              title: const Text(
                "Inventory",
                style: TextStyle(
                    color: primaryLinear2,
                    fontFamily: "Urbanist",
                    fontWeight: FontWeight.w700,
                    fontSize: 24),
              ),
              actions: [
                Container(
                  margin: const EdgeInsets.only(right: 10),
                  height: appBarHeight * 0.7,
                  decoration: BoxDecoration(
                      color: primaryBtnColor,
                      borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/create_inventory');
                    },
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 10),
                        child: commonWidgets.text(
                            text: "Add Inventory",
                            fontSize: 12,
                            fontweight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                  ),
                )
              ],
            ),
            body: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: EdgeInsets.only(left: width * 0.06),
                  height: 30,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: viewModel.inventoryCategory.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          // if (model.selectedChoices
                          //         .contains(faqs[index].title) ==
                          //     true) {
                          //   model.selectedChoices.remove(faqs[index].title);
                          //   model.removeList(faqs[index].title);
                          // } else {
                          //   model.selectedChoices.add(faqs[index].title);
                          //   model.addList(faqs[index].title);
                          // }
                          // model.notifyListeners();
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: primaryLinear2, width: 2),
                            // color: model.selectedChoices
                            //         .contains(faqs[index].title)
                            //     ? primaryColor
                            //     :
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              viewModel.inventoryCategory[index],
                              style: TextStyle(
                                  // color:
                                  //  model.selectedChoices
                                  //         .contains(faqs[index].title)
                                  //     ? Colors.white
                                  //     :
                                  color: primaryLinear2,
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.allinventories.length,
                    itemBuilder: (context, index) {
                      final inventory = viewModel.allinventories[index];

                      if (inventory.itemImage == "" ||
                          inventory.itemImage == null) {
                        viewModel.currSVG =
                            viewModel.getSvg(inventory.category);
                      }
                      return viewModel.viewInventoryWidget?.InventoryItemCard(
                          context: context,
                          height: height,
                          width: width,
                          title: inventory.itemName,
                          description: inventory.description ?? "",
                          qty: inventory.quantity,
                          status: inventory.status ?? "avaible",
                          imgUrl: inventory.itemImage ?? "",
                          svg: viewModel.currSVG);
                    },
                  ),
                ),
              ],
            )
            // : viewModel.commonWidgets.loadingAnimation(height, width),
            );
      },
    );
  }
}
