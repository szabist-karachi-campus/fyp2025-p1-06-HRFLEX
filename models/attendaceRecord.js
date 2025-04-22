const mongoose = require("mongoose");

const attendanceRecordSchema = new mongoose.Schema({
    companyId: { type: mongoose.Schema.Types.ObjectId, ref: "Company", required: true },
    locationId: { type: mongoose.Schema.Types.ObjectId, ref: "Location", required: true },
    shiftId: { type: mongoose.Schema.Types.ObjectId, ref: "Shift", required: true },
    employeeId: { type: mongoose.Schema.Types.ObjectId, ref: "Employee", required: true },
    date: { type: Date, default: Date.now },
    checkIn: { type: String },  // Clock-In Time
    checkOut: { type: String }, // Clock-Out Time
    status: { type: String, enum: ["Present", "Late", "Absent", "Leave"], default: "Absent" },
    checkoutStatus :{type: String, enum: ["Ontime", "Early", "Overtime"]},
    totalHoursWorked: { type: String },
    breaks: [{ breakIn: String, breakOut: String }], // Store multiple breaks
    totalBreakTime: { type: String, default: "00:00" } // Total break duration
});

module.exports = mongoose.model("Attendance_Record", attendanceRecordSchema);

