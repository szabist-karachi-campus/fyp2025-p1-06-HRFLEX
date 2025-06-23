import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inventory/assigned_inventory.dart/assigned_inventory_viewModel.dart';
import 'package:hrflex/screens/inventory/assigned_inventory.dart/assigned_inventory_widget.dart';
import 'package:stacked/stacked.dart';

class AssignedInventoryView extends StatelessWidget {
  const AssignedInventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AssignedInventoryViewmodel(context),
      onViewModelReady: (viewModel) =>
          viewModel.fetchAssignedInventoriesByEmployee(),
      builder: (context, viewModel, child) {
        CommonWidgets commonWidgets = CommonWidgets();
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: commonWidgets.shadowAppBar(context, "Assigned Inventory")),
          body: ListView.builder(
            itemCount: viewModel.assignedInventories.length,
            itemBuilder: (context, index) {
              return buildAssignedInventoryCard(
                  context, viewModel.assignedInventories[index]);
            },
          ),
        );
      },
    );
  }
}
