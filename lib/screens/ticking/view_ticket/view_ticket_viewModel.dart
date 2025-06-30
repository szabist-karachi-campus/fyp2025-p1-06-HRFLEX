import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/tick.dart';
import 'package:hrflex/repositories/ticking_repository.dart';
import 'package:stacked/stacked.dart';

class ViewTicketViewmodel extends BaseViewModel {
  List<Ticket> yourTickets = [];
  List<Ticket> assignedTickets = [];
  List<Ticket> filteredYourTickets = [];
  List<Ticket> filteredAssignedTickets = [];
  bool isLoading = false;
  late CommonWidgets commonWidgets;
  BuildContext context;
  List<String> status = ['In Progress', 'Resolved', 'Close'];
  String selecetedStatus = 'Open';

  // Status Filter properties
  List<String> statusFilterOptions = [
    'All',
    'Open',
    'In Progress',
    'Resolved',
    'Closed'
  ];
  String selectedStatusFilter = 'All';

  // Priority Filter properties
  List<String> priorityFilterOptions = [
    'All',
    'Low',
    'Medium',
    'High',
  ];
  String selectedPriorityFilter = 'All';

  ViewTicketViewmodel(this.context) {
    commonWidgets = CommonWidgets();
  }

  void nonEmployeeInit() {
    fetchTicketsByCreatorAndCompany();
    fetchAssignedTickets();
  }

  void companyInit() {
    fetchTicketsByCompany(context);
  }

  void employeeInit() {
    fetchTicketsByCreatorAndCompany();
  }

  // Status filter update method
  void updateStatusFilter(String filter) {
    selectedStatusFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  // Priority filter update method
  void updatePriorityFilter(String filter) {
    selectedPriorityFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  // Clear all filters
  void clearAllFilters() {
    selectedStatusFilter = 'All';
    selectedPriorityFilter = 'All';
    _applyFilters();
    notifyListeners();
  }

  // Apply both status and priority filters
  void _applyFilters() {
    // Filter your tickets
    filteredYourTickets = yourTickets.where((ticket) {
      bool statusMatch =
          _matchesStatusFilter(ticket.status ?? '', selectedStatusFilter);
      bool priorityMatch =
          _matchesPriorityFilter(ticket.priority ?? '', selectedPriorityFilter);
      return statusMatch && priorityMatch;
    }).toList();

    // Filter assigned tickets
    filteredAssignedTickets = assignedTickets.where((ticket) {
      bool statusMatch =
          _matchesStatusFilter(ticket.status ?? '', selectedStatusFilter);
      bool priorityMatch =
          _matchesPriorityFilter(ticket.priority ?? '', selectedPriorityFilter);
      return statusMatch && priorityMatch;
    }).toList();
  }

  // Check if ticket status matches the selected status filter
  bool _matchesStatusFilter(String ticketStatus, String filter) {
    if (filter == 'All') return true;

    // Normalize the status strings for comparison
    String normalizedTicketStatus = ticketStatus.toLowerCase().trim();
    String normalizedFilter = filter.toLowerCase().trim();

    // Handle different status variations
    switch (normalizedFilter) {
      case 'open':
        return normalizedTicketStatus == 'open' ||
            normalizedTicketStatus == 'pending';
      case 'in progress':
        return normalizedTicketStatus == 'in progress' ||
            normalizedTicketStatus == 'inprogress' ||
            normalizedTicketStatus == 'in_progress';
      case 'resolved':
        return normalizedTicketStatus == 'resolved' ||
            normalizedTicketStatus == 'completed';
      case 'closed':
        return normalizedTicketStatus == 'closed' ||
            normalizedTicketStatus == 'close';
      default:
        return normalizedTicketStatus == normalizedFilter;
    }
  }

  // Check if ticket priority matches the selected priority filter
  bool _matchesPriorityFilter(String ticketPriority, String filter) {
    if (filter == 'All') return true;

    // Normalize the priority strings for comparison
    String normalizedTicketPriority = ticketPriority.toLowerCase().trim();
    String normalizedFilter = filter.toLowerCase().trim();

    return normalizedTicketPriority == normalizedFilter;
  }

  // Get priority color for UI
  Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return Colors.green;
      case 'medium':
        return Colors.orange;
      case 'high':
        return Colors.red;
      case 'critical':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  // Get count for status filter
  int getStatusFilterCount(String filter) {
    if (filter == 'All') {
      return yourTickets.length + assignedTickets.length;
    }

    int yourCount = yourTickets
        .where((ticket) => _matchesStatusFilter(ticket.status ?? '', filter))
        .length;
    int assignedCount = assignedTickets
        .where((ticket) => _matchesStatusFilter(ticket.status ?? '', filter))
        .length;

    return yourCount + assignedCount;
  }

  // Get count for priority filter
  int getPriorityFilterCount(String filter) {
    if (filter == 'All') {
      return yourTickets.length + assignedTickets.length;
    }

    int yourCount = yourTickets
        .where(
            (ticket) => _matchesPriorityFilter(ticket.priority ?? '', filter))
        .length;
    int assignedCount = assignedTickets
        .where(
            (ticket) => _matchesPriorityFilter(ticket.priority ?? '', filter))
        .length;

    return yourCount + assignedCount;
  }

  // Get filter summary text
  String getFilterSummary() {
    List<String> activeFilters = [];

    if (selectedStatusFilter != 'All') {
      activeFilters.add('Status: $selectedStatusFilter');
    }

    if (selectedPriorityFilter != 'All') {
      activeFilters.add('Priority: $selectedPriorityFilter');
    }

    String filterText = activeFilters.join(', ');
    int totalResults =
        filteredYourTickets.length + filteredAssignedTickets.length;

    return 'Filtered by $filterText • $totalResults result${totalResults == 1 ? '' : 's'}';
  }

  // Get empty state message based on active filters
  String getEmptyStateMessage() {
    if (selectedStatusFilter != 'All' || selectedPriorityFilter != 'All') {
      return 'No tickets match your current filters.\nTry adjusting your filter criteria.';
    }
    return 'No tickets available.\nCreate your first ticket to get started.';
  }

  Future<void> updateTicketStatus(String ticketId, String status) async {
    try {
      isLoading = true;
      notifyListeners();

      final employeeId = GlobalizationEmployee.employee?.id ?? "";

      final response = await TickingRepository().updateTicketStatus(
        ticketId,
        employeeId,
        status,
      );

      if (response[0] == true) {
        final updatedTicket = Ticket.fromJson(response[1]);

        // Update the ticket in both lists
        _updateTicketInList(yourTickets, updatedTicket);
        _updateTicketInList(assignedTickets, updatedTicket);

        // Reapply filters after update
        _applyFilters();

        commonWidgets.successSnackBar("Status updated successfully!", context);
      } else {
        log("Ticket update failed: ${response[0]}");
        commonWidgets.snackBar(response[0], context);
      }
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("[Update Ticket] error: $e");
      commonWidgets.snackBar("Something went wrong!", context);
    }
  }

  // Helper method to update ticket in a list
  void _updateTicketInList(List<Ticket> ticketList, Ticket updatedTicket) {
    for (int i = 0; i < ticketList.length; i++) {
      if (ticketList[i].id == updatedTicket.id) {
        ticketList[i] = updatedTicket;
        break;
      }
    }
  }

  Future<void> fetchTicketsByCreatorAndCompany() async {
    try {
      isLoading = true;
      notifyListeners();

      final creatorId = GlobalizationEmployee.employee?.id ?? "";
      final companyId = GlobalizationEmployee.employee?.company_id ??
          GlobalizationCompany.company?.id ??
          "";

      final response = await TickingRepository()
          .getTicketsByCreatorAndCompany(creatorId, companyId);

      if (response[0] == true) {
        yourTickets = (response[1] as List)
            .map((ticketJson) => Ticket.fromJson(ticketJson))
            .toList();

        // Apply initial filters
        _applyFilters();
      } else {
        log("Failed to fetch tickets: ${response[0]}");
        commonWidgets.snackBar(response[0], context);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("[View Ticker] error: $e ");
      commonWidgets.snackBar("Something went wrong!", context);
    }
  }

  Future<void> fetchTicketsByCompany(BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();

      final companyId = GlobalizationCompany.company?.id ?? "";

      if (companyId.isEmpty) {
        commonWidgets.snackBar("Company ID is missing!", context);
        isLoading = false;
        notifyListeners();
        return;
      }

      final response =
          await TickingRepository().getAllTicketsByCompany(companyId);

      if (response[0] == true) {
        yourTickets = (response[1] as List)
            .map((ticketJson) => Ticket.fromJson(ticketJson))
            .toList();

        _applyFilters(); // Optional filtering
      } else {
        log("Failed to fetch company tickets: ${response[0]}");
        commonWidgets.snackBar(response[0], context);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("[fetchTicketsByCompany] error: $e");
      commonWidgets.snackBar("Something went wrong!", context);
    }
  }

  Future<void> fetchAssignedTickets() async {
    try {
      isLoading = true;
      notifyListeners();

      final employeeId = GlobalizationEmployee.employee?.id ?? "";

      final response = await TickingRepository().getAssignedTickets(employeeId);

      if (response[0] == true) {
        assignedTickets = (response[1] as List)
            .map((ticketJson) => Ticket.fromJson(ticketJson))
            .toList();

        // Apply initial filters
        _applyFilters();
      } else {
        log("Failed to fetch tickets: ${response[0]}");
        commonWidgets.snackBar(response[0], context);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("[View Ticker] error: $e ");
      commonWidgets.snackBar("Something went wrong!", context);
    }
  }

  // Method to refresh tickets and maintain current filters
  Future<void> refreshTickets() async {
    // Store current filters
    String currentStatusFilter = selectedStatusFilter;
    String currentPriorityFilter = selectedPriorityFilter;

    // Fetch fresh data
    await fetchTicketsByCreatorAndCompany();
    if (assignedTickets.isNotEmpty) {
      await fetchAssignedTickets();
    }

    // Reapply the filters
    selectedStatusFilter = currentStatusFilter;
    selectedPriorityFilter = currentPriorityFilter;
    _applyFilters();
  }

  // Backward compatibility - keeping the old methods for any existing references
  @deprecated
  void updateFilter(String filter) {
    updateStatusFilter(filter);
  }

  @deprecated
  int getFilterCount(String filter) {
    return getStatusFilterCount(filter);
  }
}
