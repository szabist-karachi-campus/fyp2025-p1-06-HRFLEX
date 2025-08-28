class LeaveRequest {
  final String? id;
  final String requestSentAt;
  final String companyId;
  final String senderEmployeeId;
  final String receiverHrId;
  final String companyEmail;
  final String senderEmployeeEmail;
  final String receiverHrEmail;
  final String senderEmployeeName;
  final String leaveDetails;
  final String leaveStatus;

  LeaveRequest({
    required this.id,
    required this.requestSentAt,
    required this.companyId,
    required this.senderEmployeeId,
    required this.receiverHrId,
    required this.companyEmail,
    required this.senderEmployeeEmail,
    required this.receiverHrEmail,
    required this.senderEmployeeName,
    required this.leaveDetails,
    required this.leaveStatus,
  });

  factory LeaveRequest.fromJson(Map<String, dynamic> json) {
    return LeaveRequest(
      id: json['_id'],
      requestSentAt: json['request_sent_at'],
      companyId: json['company_id'],
      senderEmployeeId: json['sender_employee_id'],
      receiverHrId: json['receiver_hr_id'],
      companyEmail: json['company_email'],
      senderEmployeeEmail: json['sender_employee_email'],
      receiverHrEmail: json['receiver_hr_email'],
      senderEmployeeName: json['sender_employee_name'],
      leaveDetails: json['leave_details'],
      leaveStatus: json['leave_status'],
    );
  }
}
