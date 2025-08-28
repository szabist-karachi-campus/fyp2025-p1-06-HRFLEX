
const express = require('express');
const router = express.Router();
const CompanyInfo = require('../../models/company_data');
const Company = require("../../models/company");
const EmployeeAttendance = require("../../models/attendance");
const Employees = require("../../models/employee");
const AttendanceRecord = require("../../models/attendaceRecord");
const attendaceRecord = require('../../models/attendaceRecord');
const moment = require("moment");
const Profile = require("../../models/profile");
const  generateDailyAttendancePDF  = require('../../config/attendace_report/attendace_report');





module.exports.all_locations = async (req, res) => {

    // this api function returns all the locations that have same company_id
    const { company_id } = req.params;

    try {


        // validate input
        if (!company_id) {
            return res.status(400).json({ message: "company_id is required" });
        }

        // get company info
        const company_info = await CompanyInfo.findOne({ company_id: company_id }).lean();

        // validate company info
        if (!company_info) {
            return res.status(404).json({ message: "no user found" });
        }


        // return response if everything work fine
        return res.status(200).json({ locations: company_info.locations });


    } catch (e) {
        console.error("Error fetching locations:", e);
        return res.status(500).json({ message: "server error" });
    }


}


module.exports.start_attendance = async (req, res) => {

    try {

        const { company_id, shift_id, starting_date } = req.body;

        if (!company_id || !starting_date || !shift_id) {
            return res.status(400).json({ error: "Missing Required Fields" });
        }

        const company_info = await CompanyInfo.findOne({ company_id });

        if (!company_info || !company_info.locations || company_info.locations.length === 0) {
            return res.status(404).json({ message: "No locations found for this company." });
        }


        // Find the first shift matching shift_title
        const shift = company_info.locations
            .flatMap(location => location.shifts) // Flatten all shifts into a single array
            .find(shift => shift._id.toString() === shift_id.toString()); /// Find the first matching shift

        if (!shift) {
            return res.status(404).json({ message: "Shift not found for the given shift title." });
        }

        const employees = await Employees.find({ "assigned_shift_id": shift._id }).select('_id');

        const employeeIds = employees.map(emp => emp._id);
        const employeeAtt = new EmployeeAttendance({
            company_id: company_id,
            company_name: company_info.company_name,
            shift_id: shift._id,
            shift_name: shift.shift_id,
            startedAt: starting_date,
            isOpen: true,
            employees: employeeIds,

        });

        await employeeAtt.save();

        if (employeeAtt) {

            const updatedCompanyInfo = await CompanyInfo.findOneAndUpdate(
                { company_id, "locations.shifts._id": shift._id }, // Find the specific shift by ID
                { $set: { "locations.$[].shifts.$[shift].isStarted": true } }, // Update only the matched shift
                { arrayFilters: [{ "shift._id": shift._id }], new: true }
            );

            if (!updatedCompanyInfo) {
                return res.status(500).json({ message: "Failed to update shift status" });
            }


            return res.status(200).json({ success: "successful", data: employeeAtt });

        }



    } catch (e) {
        console.error("Eror fetching shifts:", e);
        return res.status(500).json({ message: "Internal Server Error" });
    }
}

// distance from current location and assigned location
const haversineDistance = (lat1, lon1, lat2, lon2) => {
    const toRad = (value) => (value * Math.PI) / 180;
    const R = 6371000; // Earth radius in meters
    const dLat = toRad(lat2 - lat1);
    const dLon = toRad(lon2 - lon1);
    const a =
        Math.sin(dLat / 2) * Math.sin(dLat / 2) +
        Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) *
        Math.sin(dLon / 2) * Math.sin(dLon / 2);
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return R * c; // Distance in meters
};


//  Clock-In API
module.exports.clock_in = async (req, res) => {
    try {
        const { employeeId, companyId, locationId, shiftId, latitude, longitude, checkInTime } = req.body;

        const employee = await Employees.findById(employeeId);
        if (!employee) return res.status(404).json({ message: "Employee not found" });

        const company = await CompanyInfo.findOne({ company_id: employee.company_id });
        if (!company) return res.status(404).json({ message: "Company not found" });

        const location = company.locations.find(loc => loc._id.toString() === locationId);
        if (!location) return res.status(404).json({ message: "Location not found" });

        const { latitude: lat, longitude: lng } = location.coordinates;

        console.log(`Lat: ${lat}, Lng: ${lng}`);

        // Calculate Distance
        const distance = haversineDistance(latitude, longitude, lat, lng);
        if (distance > location.range) {
            return res.status(403).json({ message: "You are outside the allowed location range!" });
        }

        // Find the shift
        const shift = location.shifts.find(shift => shift._id.toString() === shiftId);
        if (!shift) return res.status(404).json({ message: "Shift not found" });

        const shiftStart = new Date(shift.start_at);
        const checkIn = new Date(checkInTime);

        let status = "Absent"; // Default status

        if (checkIn.getTime() === shiftStart.getTime()) {
            status = "Present";
        } else if (checkIn.getTime() > shiftStart.getTime()) {
            status = "Late";
        } else {
            status = "Present";
        }

        // Record Attendance
        const attendance = new AttendanceRecord({
            employeeId,
            companyId,
            locationId,
            shiftId,
            checkIn: checkInTime,
            status, // Store the attendance status
        });

        await attendance.save();
        res.status(200).json({ message: "Clock-in recorded successfully", attendance });
    } catch (error) {
        res.status(500).json({ message: "Server error", error });
    }
};


module.exports.break_in = async (req, res) => {
    try {
        const { employeeId, breakInTime } = req.body;

        const startOfDay = new Date();
        startOfDay.setUTCHours(0, 0, 0, 0); // Start of day
        const endOfDay = new Date();
        endOfDay.setUTCHours(23, 59, 59, 999); // End of day

        // Find today's attendance record for the employee
        const attendance = await AttendanceRecord.findOne({
            employeeId: employeeId,
            date: { $gte: startOfDay, $lte: endOfDay }, // Today's date range
        });

        if (!attendance) return res.status(404).json({ message: "Attendance not found" });

        // Add a new break entry with only breakIn time
        attendance.breaks.push({ breakIn: breakInTime });

        await attendance.save();
        return res.status(200).json({ message: "Break-in recorded", attendance });
    } catch (error) {
        return res.status(500).json({ message: "Server error", error });
    }
};


module.exports.break_out = async (req, res) => {
    try {
        const { employeeId, breakOutTime } = req.body;


        const startOfDay = new Date();
        startOfDay.setUTCHours(0, 0, 0, 0); // Start of day
        const endOfDay = new Date();
        endOfDay.setUTCHours(23, 59, 59, 999); // End of day

        // Find today's attendance record for the employee
        const attendance = await AttendanceRecord.findOne({
            employeeId: employeeId,
            date: { $gte: startOfDay, $lte: endOfDay }, // Today's date range
        });

        if (!attendance) return res.status(404).json({ message: "Attendance not found" });

        let breaks = attendance.breaks;

        if (breaks.length === 0 || breaks[breaks.length - 1].breakOut) {
            return res.status(400).json({ message: "No active break-in found!" });
        }

        // Update last break entry with break-out time
        breaks[breaks.length - 1].breakOut = breakOutTime;

        // Calculate total break time
        let totalBreakMinutes = 0;
        breaks.forEach(b => {
            if (b.breakIn && b.breakOut) {
                const start = moment(b.breakIn, "HH:mm");
                const end = moment(b.breakOut, "HH:mm");
                totalBreakMinutes += end.diff(start, 'minutes');
            }
        });

        // Convert total minutes to HH:mm format
        const totalBreakTime = `${Math.floor(totalBreakMinutes / 60)
            .toString().padStart(2, "0")}:${(totalBreakMinutes % 60)
                .toString().padStart(2, "0")}`;

        attendance.totalBreakTime = totalBreakTime;

        await attendance.save();
        res.status(200).json({ message: "Break-out recorded", attendance });
    } catch (error) {
        res.status(500).json({ message: "Server error", error });
    }
};

module.exports.clock_out = async (req, res) => {
    try {
        const { employeeId, checkOutTime } = req.body;

        // Fix the date query to get today's attendance record
        const startOfDay = new Date();
        startOfDay.setUTCHours(0, 0, 0, 0); // Start of day
        const endOfDay = new Date();
        endOfDay.setUTCHours(23, 59, 59, 999); // End of day

        const attendance = await AttendanceRecord.findOne({
            employeeId: employeeId,
            checkOut: { $exists: false },
        }).sort({ date: -1 });

        if (!attendance) {
            return res.status(404).json({ message: "No open attendance record found" });
        }

        // Fetch shift details based on shiftId from the attendance record
        const company = await CompanyInfo.findOne({
            "locations.shifts._id": attendance.shiftId, // Search for the shiftId in the shifts array
        });

        if (!company) {
            return res.status(404).json({ message: "Company or shift not found" });
        }

        // Find the shift from the company's locations
        const shift = company.locations
            .flatMap((location) => location.shifts) // Flatten the shifts array from all locations
            .find((shift) => shift._id.toString() === attendance.shiftId.toString());

        if (!shift) {
            return res.status(404).json({ message: "Shift not found" });
        }

        // Ensure check-out time is valid
        const checkInTime = new Date(attendance.checkIn);
        const checkOutTimeDate = new Date(checkOutTime);

        if (checkOutTimeDate < checkInTime) {
            return res.status(400).json({ message: "Check-out time cannot be before check-in time" });
        }

        // Handling night shift, where the check-out might be on the next day (shift spanning past midnight)
        const shiftStartTime = new Date(shift.start_at);
        const shiftEndTime = new Date(shift.end_at);

        // Night shift scenario: End time is on the next day
        if (shiftStartTime > shiftEndTime) {
            // If check-out time is earlier than shift start time, it's invalid
            if (checkOutTimeDate < shiftStartTime) {
                return res.status(400).json({ message: "Check-out time cannot be before shift start time" });
            }
        }
        // } else {
        //     // Regular shifts: Check-out time must be within the shift time range
        //     if (checkOutTimeDate < shiftStartTime || checkOutTimeDate > shiftEndTime) {
        //         return res.status(400).json({ message: "Check-out time is outside of the shift time" });
        //     }
        // }

        // Calculate total hours worked in decimal format (milliseconds to hours)
        const totalWorkedMillis = checkOutTimeDate - checkInTime;

        // If check-out is on the next day (e.g., night shift), adjust the total worked time
        let totalWorkedHours = totalWorkedMillis / (1000 * 60 * 60); // Convert milliseconds to hours

        // If the work duration goes over 24 hours, adjust for night shift
        if (shiftStartTime > shiftEndTime && checkOutTimeDate < shiftStartTime) {
            totalWorkedHours += 24;
        }

        totalWorkedHours = totalWorkedHours.toFixed(1); // Round to one decimal place

        // Calculate checkout status
        const shiftEnd = new Date(shift.end_at);
        const actualCheckOut = new Date(checkOutTime);
        const diffInMinutes = (actualCheckOut - shiftEnd) / (1000 * 60);

        let checkoutStatus = "Ontime";
        if (diffInMinutes < -10) {
            checkoutStatus = "Early";
        } else if (diffInMinutes > 10) {
            checkoutStatus = "Overtime";
        }


        // Save the check-out time in the attendance record
        attendance.checkOut = checkOutTime;
        attendance.totalHoursWorked = totalWorkedHours;
        await attendance.save();

        // Return response with the clock-out details and total hours worked
        return res.status(200).json({
            message: "Clock-out recorded",
            attendance,
            totalHoursWorked: `${totalWorkedHours} hours`,
        });
    } catch (error) {
        return res.status(500).json({ message: "Server error", error });
    }
};


module.exports.getAttendanceByShift = async (req, res) => {
    try {
        const { companyId, shiftId } = req.params;

        // Validate companyId and shiftId
        if (!mongoose.Types.ObjectId.isValid(companyId) || !mongoose.Types.ObjectId.isValid(shiftId)) {
            return res.status(400).json({ message: "Invalid company or shift ID" });
        }

        // Find attendance records for the shift
        const attendanceRecords = await EmployeeAttendance.find({ shiftId })
            .populate("employeeId", "name email") // Populate employee details
            .sort({ date: -1 }); // Sort by latest attendance

        // Check if attendance records exist
        if (!attendanceRecords.length) {
            return res.status(404).json({ message: "No attendance records found for this shift" });
        }

        return res.status(200).json({ success: true, data: attendanceRecords });
    } catch (error) {
        return res.status(500).json({ success: false, message: "Server error", error: error.message });
    }
};


module.exports.isAttendaceStarted = async (req, res) => {
    try {

        const { companyId, shiftId } = req.body;

        // Validate companyId and shiftId
        if (!companyId || !shiftId) {
            return res.status(400).json({ message: "Invalid company or shift ID" });
        }

        const isOpen = await EmployeeAttendance.findOne({
            company_id: companyId.toString(),
            shift_id: shiftId.toString()
        });
        console.log(isOpen.isOpen);
        return res.status(200).json({ success: true, IsOpen: isOpen.isOpen });



    } catch (e) {
        return res.status(500).json({ success: false, message: "Server error", error: e.message });
    }

}

module.exports.getAttedanceRecord = async (req, res) => {

    try {

        const { employee_id } = req.params;

        const record = await AttendanceRecord.findOne({ 'employeeId': employee_id }).sort({ date: -1 });

        if (record) {
            return res.status(200).json({ success: true, data: record });
        }
        if (!record) {
            return res.status(404).json({ success: "not data found" });
        }

    } catch (e) {
        return res.status(500).json({ success: false, message: "Server error", error: e.message });
    }
}

module.exports.getAllAttendanceRecord = async (req, res) => {

    try {

        const { shift_id } = req.params;

        const record = await EmployeeAttendance.findOne({ 'shift_id': shift_id });

        if (record) {
            return res.status(200).json({ success: true, data: record });
        }
        if (!record) {
            return res.status(404).json({ success: "not data found" });
        }

    } catch (e) {
        return res.status(500).json({ success: false, message: "Server error", error: e.message });
    }
}


module.exports.getAllRecordByDate = async (req, res) => {
    try {
        const { shiftId, date } = req.body;

        if (!shiftId || !date) {
            return res.status(400).json({ message: 'shiftId and date are required' });
        }

        // Convert string date to start and end of the day to match full date
        const selectedDate = new Date(date);
        const startOfDay = new Date(selectedDate.setHours(0, 0, 0, 0));
        const endOfDay = new Date(selectedDate.setHours(23, 59, 59, 999));


        // Step 1: Fetch Attendance Records and  employeeId
        const records = await AttendanceRecord.find({
            shiftId: shiftId,
            date: { $gte: startOfDay, $lte: endOfDay }
        }).populate({ path: 'employeeId', model: 'Employees' });

        // Step 2: Fetch only `profile_image` and `employee_id` from Profile collection
        const profileMap = await Profile.find(
            { 'overview.employee_id': { $in: records.map(r => r.employeeId._id) } },
            { 'profile.profile_image': 1, 'overview.employee_id': 1 }
        );

        // Step 3: Create a map of employeeId to profile_image
        const profileImageMap = profileMap.reduce((acc, profile) => {
            const employeeId = profile.overview.employee_id.toString(); // Convert employee_id to string
            acc[employeeId] = profile.profile.profile_image;  // Map employeeId to profile_image URL
            return acc;
        }, {});

        // Step 4: Merge profile_image into each attendance record
        const modifiedRecords = records.map(record => {
            const imageUrl = profileImageMap[record.employeeId._id.toString()] || null;  // Default to null if no image found
            return {
                ...record.toObject(),  // Convert mongoose document to plain object
                profileImage: imageUrl  // Add the profile_image URL to the record
            };
        });
        res.status(200).json(modifiedRecords);
    } catch (error) {
        console.error('Error fetching attendance records:', error);
        res.status(500).json({ message: 'Server error' });
    }
};


module.exports.mark_absentees_by_shift = async (req, res) => {
    try {
        const now = new Date();

        // Get all companies
        const companies = await CompanyInfo.find();

        for (const company of companies) {
            for (const location of company.locations) {
                for (const shift of location.shifts) {
                    const shiftEndTime = new Date(shift.end_at);

                    // Match current time (hour and minute) with shift end time
                    if (
                        now.getUTCHours() === new Date(shiftEndTime).getUTCHours() &&
                        now.getUTCMinutes() === new Date(shiftEndTime).getUTCMinutes()
                    ) {
                        // Mark absent for this shift
                        const today = new Date();
                        today.setUTCHours(0, 0, 0, 0);
                        const tomorrow = new Date(today);
                        tomorrow.setDate(today.getDate() + 1);

                        // Get employees assigned to this shift
                        const employeesInShift = await Employees.find({
                            shiftId: shift._id,
                            locationId: location._id,
                            companyId: company._id
                        });

                        for (const emp of employeesInShift) {
                            const attendanceExists = await AttendanceRecord.findOne({
                                employeeId: emp._id,
                                date: { $gte: today, $lt: tomorrow }
                            });

                            if (!attendanceExists) {
                                await AttendanceRecord.create({
                                    employeeId: emp._id,
                                    companyId: emp.companyId,
                                    locationId: emp.locationId,
                                    shiftId: emp.shiftId,
                                    date: today,
                                    status: "Absent"
                                });
                            }
                        }
                    }
                }
            }
        }

        return res.status(200).json({ message: "Absent employees marked after shift end time." });
    } catch (error) {
        return res.status(500).json({ message: "Server error", error });
    }
};

module.exports.daily_report = async (req, res) => {
    const { companyId, date } = req.body;

    if (!companyId || !date) {
        return res.status(400).json({ message: "companyId and date are required" });
    }

    try {
        await generateDailyAttendancePDF(companyId, date, res);
    } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Failed to generate report" });
    }
}

