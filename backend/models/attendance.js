const mongoose = require("mongoose");

const EmployeeAttendanceSchema = new mongoose.Schema({

    company_id: {
        type: String,
        require: true,
    },
    company_name: {
        type: String,
        require: true,
    },
    shift_id: {
        type: String,
        require: true,
    },
    shift_name: {
        type: String,
        require: true,
    },
    startedAt: {
        type: Date,
    },
    isOpen: {
        type: Boolean,
        default: true,
    },

    employees: [{ type: mongoose.Schema.Types.ObjectId, ref: "Employee" }]


});

module.exports = mongoose.model("EmployeeAttendance", EmployeeAttendanceSchema);