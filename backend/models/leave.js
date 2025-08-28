const mongoose = require('mongoose');

let leaveStatusSchema = new mongoose.Schema({
    "request_sent_at": {
        type: String,
        required: true
    },
    "company_id": {
        type: String,
        required: true
    },
    "sender_employee_id": {
        type: String,
        required: true,
        ref: "Employees"
    },
    "receiver_hr_id": {
        type: String,
        required: true
    },
    "company_email": {
        type: String,
        required: true
    },
    "sender_employee_email": {
        type: String,
        required: true
    },
    "receiver_hr_email": {
        type: String,
        required: true
    },
    "sender_employee_name": {
        type: String,
        required: true
    },
    "leave_details": {
        type: String,
        required: true
    },
    "leave_status": {
        type: String,
        enum: ['pending', 'approved', 'rejected'], // Enum for leave status
        default: 'pending', // Default value
        required: true
    }
});

module.exports = mongoose.model("LeaveStatus", leaveStatusSchema);
