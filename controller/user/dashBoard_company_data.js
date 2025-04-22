const mongoose = require('mongoose');
const Employee = require('../../models/employee');
const Leave = require('../../models/leave');
const AttendanceRecord = require('../../models/attendaceRecord');


module.exports.get_company_dashBoard_data = async (req, res) => {
    try {

        const { companyId } = req.params;

        const employees = await Employee.find({ company_id: companyId });
        const totalleaves = await Leave.find({ company_id: companyId, leave_status: 'approved' });

        const result = await AttendanceRecord.aggregate([
            {
                $match: {
                    companyId: new mongoose.Types.ObjectId(companyId),
                    breaks: { $exists: true, $ne: [] } // Ensures the record has breaks
                }
            },
            {
                $addFields: {
                    lastBreak: { $arrayElemAt: ["$breaks", -1] } // Get last break
                }
            },
            {
                $match: {
                    "lastBreak.breakOut": { $in: [null, "", undefined] } // No breakOut, meaning still on break
                }
            },
            {
                $group: {
                    _id: null, // Grouping everything together
                    totalOnBreak: { $sum: 1 } // Count the number of documents
                }
            }
        ]);

        const totalPresent = await AttendanceRecord.aggregate([
            {
                $match: {
                    companyId: new mongoose.Types.ObjectId(companyId),
                    checkIn: { $exists: true, $ne: null, $ne: "" },
                    $or: [
                        { checkOut: { $exists: false } },
                        { checkOut: null },
                        { checkOut: "" }
                    ]
                }
            },
            {
                $group: {
                    _id: null,
                    totalActiveEmployees: { $sum: 1 }
                }
            }
        ]);

        const totalActive = totalPresent[0]?.totalActiveEmployees || 0;

        const totalOnBreak = result[0]?.totalOnBreak || 0;


        return res.status(200).json({ employee: employees.length, leaves: totalleaves.length, totalBreak: totalOnBreak,totalPresent: totalActive });


    } catch (e) {
        return res.status(500).json({ error: "Server Error", message: e.message });
    }
}