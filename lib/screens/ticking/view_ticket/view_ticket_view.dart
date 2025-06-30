import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/ticking/view_ticket/view_ticket_viewModel.dart';
import 'package:hrflex/screens/ticking/view_ticket/view_ticket_widget.dart';
import 'package:stacked/stacked.dart';

class ViewTicketView extends StatelessWidget {
  String? role;
  ViewTicketView(this.role, {super.key});

  final CommonWidgets commonWidgets = CommonWidgets();
  final ViewTicketWidget viewTicketWidget = ViewTicketWidget();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    double appBarHeight = AppBar().preferredSize.height;

    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewTicketViewmodel(context),
      onViewModelReady: (viewModel) {
        log("[View Tickets Role] $role");
        if (role == "empployee") {
          viewModel.employeeInit();
        } else if (role == "company") {
          viewModel.companyInit();
        } else {
          viewModel.nonEmployeeInit();
        }
      },
      builder: (context, viewModel, child) {
        return role != "employee" && role != "company"
            ? DefaultTabController(
                length: 2,
                child: Scaffold(
                    backgroundColor: Colors.grey[50],
                    appBar: AppBar(
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      surfaceTintColor: Colors.white,
                      leading: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back,
                              color: primaryLinear2)),
                      backgroundColor: Colors.white,
                      title: const Text(
                        "Tickets",
                        style: TextStyle(
                            color: primaryLinear2,
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w700,
                            fontSize: 24),
                      ),
                      actions: [
                        IconButton(
                            onPressed: () {
                              Navigator.pushNamed(context, "/create_ticket",
                                  arguments: {"role": role});
                            },
                            icon: const Icon(
                              Icons.add,
                              color: primaryLinear2,
                              size: 28,
                            ))
                      ],
                      bottom: PreferredSize(
                        preferredSize: const Size.fromHeight(48),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const TabBar(
                              labelStyle: TextStyle(
                                fontSize: 14,
                                fontFamily: "urbanist",
                                fontWeight: FontWeight.w600,
                                color: primaryLinear2,
                              ),
                              unselectedLabelStyle: TextStyle(
                                fontSize: 14,
                                fontFamily: "urbanist",
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                              indicatorPadding: EdgeInsets.zero,
                              tabs: [
                                Tab(text: "Assigned"),
                                Tab(text: "Your Tickets")
                              ]),
                        ),
                      ),
                    ),
                    body: Column(
                      children: [
                        // Enhanced Filter Section
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Status Filter Row

                              Container(
                                height: 50,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: viewModel.statusFilterOptions
                                        .map((filter) {
                                      bool isSelected =
                                          viewModel.selectedStatusFilter ==
                                              filter;
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () => viewModel
                                                .updateStatusFilter(filter),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            child: AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 200),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 8),
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? primaryLinear2
                                                    : Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: isSelected
                                                      ? primaryLinear2
                                                      : Colors.grey
                                                          .withOpacity(0.3),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    filter,
                                                    style: TextStyle(
                                                      color: isSelected
                                                          ? Colors.white
                                                          : Colors.grey[700],
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 13,
                                                      fontFamily: "Urbanist",
                                                    ),
                                                  ),
                                                  if (isSelected &&
                                                      filter != 'All') ...[
                                                    const SizedBox(width: 6),
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white
                                                            .withOpacity(0.3),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Text(
                                                        viewModel
                                                            .getStatusFilterCount(
                                                                filter)
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),

                              // Priority Filter Row
                              Container(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 12, 16, 8),
                                child: Text(
                                  "Priority",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[700],
                                    fontFamily: "Urbanist",
                                  ),
                                ),
                              ),
                              Container(
                                height: 50,
                                padding:
                                    const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: viewModel.priorityFilterOptions
                                        .map((filter) {
                                      bool isSelected =
                                          viewModel.selectedPriorityFilter ==
                                              filter;
                                      Color priorityColor =
                                          viewModel.getPriorityColor(filter);
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () => viewModel
                                                .updatePriorityFilter(filter),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            child: AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 200),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 8),
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? priorityColor
                                                    : Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: isSelected
                                                      ? priorityColor
                                                      : Colors.grey
                                                          .withOpacity(0.3),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (filter != 'All') ...[
                                                    Container(
                                                      width: 8,
                                                      height: 8,
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? Colors.white
                                                            : priorityColor,
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                  ],
                                                  Text(
                                                    filter,
                                                    style: TextStyle(
                                                      color: isSelected
                                                          ? Colors.white
                                                          : Colors.grey[700],
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 13,
                                                      fontFamily: "Urbanist",
                                                    ),
                                                  ),
                                                  if (isSelected &&
                                                      filter != 'All') ...[
                                                    const SizedBox(width: 6),
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white
                                                            .withOpacity(0.3),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Text(
                                                        viewModel
                                                            .getPriorityFilterCount(
                                                                filter)
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Results Summary
                        if (viewModel.selectedStatusFilter != 'All' ||
                            viewModel.selectedPriorityFilter != 'All')
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            color: Colors.blue[50],
                            child: Row(
                              children: [
                                Icon(Icons.info_outline,
                                    size: 16, color: Colors.blue[600]),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    viewModel.getFilterSummary(),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => viewModel.clearAllFilters(),
                                  child: Text(
                                    "Clear all",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue[700],
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // TabBarView
                        Expanded(
                          child: TabBarView(children: [
                            _buildTicketList(
                                context,
                                viewModel,
                                viewModel.filteredAssignedTickets,
                                height,
                                width,
                                role!,
                                "assigned"),
                            _buildTicketList(
                                context,
                                viewModel,
                                viewModel.filteredYourTickets,
                                height,
                                width,
                                role!,
                                "your"),
                          ]),
                        ),
                      ],
                    )),
              )
            : Scaffold(
                backgroundColor: Colors.grey[50],
                appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: role == "company"
                      ? CommonWidgets().shadowAppBar(context, "Tickets")
                      : CommonWidgets().appBarwithSuffix(
                          context,
                          "Tickets",
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child:
                                Icon(Icons.arrow_back, color: primaryLinear2),
                          ),
                          IconButton(
                            onPressed: () async {
                              final response = await Navigator.pushNamed(
                                  context, "/create_ticket",
                                  arguments: {"role": role});
                              if (response == true) {
                                viewModel.employeeInit();
                              }
                            },
                            icon: const Icon(
                              Icons.add,
                              color: primaryBtnColor,
                              size: 28,
                            ),
                          ),
                        ),
                ),
                body: Column(
                  children: [
                    // Enhanced Filter Section for Employee and company
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status Filter Row
                          Container(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                            child: Row(
                              children: [
                                Icon(Icons.filter_list,
                                    size: 18, color: Colors.grey[600]),
                                const SizedBox(width: 8),
                                Text(
                                  "Status",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[700],
                                    fontFamily: "Urbanist",
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children:
                                    viewModel.statusFilterOptions.map((filter) {
                                  bool isSelected =
                                      viewModel.selectedStatusFilter == filter;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () => viewModel
                                            .updateStatusFilter(filter),
                                        borderRadius: BorderRadius.circular(20),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? primaryLinear2
                                                : Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                              color: isSelected
                                                  ? primaryLinear2
                                                  : Colors.grey
                                                      .withOpacity(0.3),
                                              width: 1.5,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                filter,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : Colors.grey[700],
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 13,
                                                  fontFamily: "Urbanist",
                                                ),
                                              ),
                                              if (isSelected &&
                                                  filter != 'All') ...[
                                                const SizedBox(width: 6),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.3),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    viewModel
                                                        .getStatusFilterCount(
                                                            filter)
                                                        .toString(),
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),

                          // Priority Filter Row
                          Container(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                            child: Text(
                              "Priority",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                                fontFamily: "Urbanist",
                              ),
                            ),
                          ),
                          Container(
                            height: 50,
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: viewModel.priorityFilterOptions
                                    .map((filter) {
                                  bool isSelected =
                                      viewModel.selectedPriorityFilter ==
                                          filter;
                                  Color priorityColor =
                                      viewModel.getPriorityColor(filter);
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () => viewModel
                                            .updatePriorityFilter(filter),
                                        borderRadius: BorderRadius.circular(20),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? priorityColor
                                                : Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                              color: isSelected
                                                  ? priorityColor
                                                  : Colors.grey
                                                      .withOpacity(0.3),
                                              width: 1.5,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if (filter != 'All') ...[
                                                Container(
                                                  width: 8,
                                                  height: 8,
                                                  decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? Colors.white
                                                        : priorityColor,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                              ],
                                              Text(
                                                filter,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : Colors.grey[700],
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 13,
                                                  fontFamily: "Urbanist",
                                                ),
                                              ),
                                              if (isSelected &&
                                                  filter != 'All') ...[
                                                const SizedBox(width: 6),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.3),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    viewModel
                                                        .getPriorityFilterCount(
                                                            filter)
                                                        .toString(),
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Results Summary
                    if (viewModel.selectedStatusFilter != 'All' ||
                        viewModel.selectedPriorityFilter != 'All')
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        color: Colors.blue[50],
                        child: Row(
                          children: [
                            Icon(Icons.info_outline,
                                size: 16, color: Colors.blue[600]),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                viewModel.getFilterSummary(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => viewModel.clearAllFilters(),
                              child: Text(
                                "Clear all",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Ticket List
                    Expanded(
                      child: _buildTicketList(
                          context,
                          viewModel,
                          viewModel.filteredYourTickets,
                          height,
                          width,
                          role!,
                          "your"),
                    ),
                  ],
                ),
              );
      },
    );
  }

  Widget _buildTicketList(
    BuildContext context,
    ViewTicketViewmodel viewModel,
    List tickets,
    double height,
    double width,
    String role,
    String ticketType,
  ) {
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (tickets.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.assignment_outlined,
                size: 48,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "No tickets found",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
                fontFamily: "Urbanist",
              ),
            ),
            const SizedBox(height: 8),
            Text(
              viewModel.getEmptyStateMessage(),
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                fontFamily: "Urbanist",
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await viewModel.refreshTickets();
      },
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: viewTicketWidget.buildTicketCard(
              context,
              tickets[index],
              height,
              width,
              viewModel,
              role,
            ),
          );
        },
      ),
    );
  }
}
