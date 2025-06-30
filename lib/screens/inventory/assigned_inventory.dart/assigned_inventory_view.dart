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
          body: viewModel.assignedInventories.isEmpty
              ? _buildEmptyState(context)
              : ListView.builder(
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Inventory icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(60),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              size: 60,
              color: Colors.grey[400],
            ),
          ),

          const SizedBox(height: 24),

          // Title
          Text(
            "No Inventory Assigned",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "You don't have any inventory items assigned to you at the moment.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// Alternative compact empty state widget if you prefer a smaller version
class CompactEmptyInventoryState extends StatelessWidget {
  const CompactEmptyInventoryState({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            "No Inventory Items",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Check back later for assigned items",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
