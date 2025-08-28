const mongoose = require('mongoose');
const Employee = require('../../models/employee');
const Leave = require('../../models/leave');
const AttendanceRecord = require('../../models/attendaceRecord');
const employeeProfile = require("../../models/profile");



module.exports.get_company_dashBoard_data = async (req, res) => {
    try {
        const { companyId } = req.params;

        // Get total Employees
        const employees = await Employee.find({ company_id: companyId });
        const employeeIds = employees.map((emp) => emp._id);
        const totalEmployyes = await employeeProfile.find({
            "overview.employee_id": { $in: employeeIds },
        });

        
        // Get total on leave
        const totalleaves = await Leave.find({
            company_id: companyId,
            leave_status: 'approved'
        }).lean();
        const senderIds = totalleaves.map(l => l.sender_employee_id.toString());
        const EmployeeTotalLeaves = await employeeProfile.find({
            'overview.employee_id': { $in: senderIds }
        }).lean();


        // Get total on breal
        const breakRecords = await AttendanceRecord.aggregate([
            {
                $match: {
                    companyId: new mongoose.Types.ObjectId(companyId),
                    breaks: { $exists: true, $ne: [] }
                }
            },
            {
                $addFields: {
                    lastBreak: { $arrayElemAt: ["$breaks", -1] }
                }
            },
            {
                $match: {
                    "lastBreak.breakOut": { $in: [null, "", undefined] }
                }
            },
            {
                $project: {
                    employeeId: 1
                }
            }
        ]);
        const breakEmployeeIds = breakRecords.map(r => r.employeeId);
        const breakEmployees = await employeeProfile.find({
            "overview.employee_id": { $in: breakEmployeeIds },
        });
   
        // Get all present
        const presentRecords = await AttendanceRecord.find({
            companyId: companyId,
            checkIn: { $exists: true, $ne: null, $ne: "" },
            $or: [
                { checkOut: { $exists: false } },
                { checkOut: null },
                { checkOut: "" }
            ]
        });
        const presentEmployeeIds = presentRecords.map(r => r.employeeId);
        const presentEmployees = await employeeProfile.find({
            "overview.employee_id": { $in: presentEmployeeIds },
        });





        return res.status(200).json({
            success:true,
            employee: totalEmployyes,
            leaves: EmployeeTotalLeaves,
            breakEmployee: breakEmployees,
            presentEmployee: presentEmployees,
            // totalBreak: totalOnBreak,
            // totalPresent: totalPresent
        });

    } catch (e) {
        console.error("Dashboard Error:", e);
        return res.status(500).json({ error: "Server Error", message: e.message });
    }
};
