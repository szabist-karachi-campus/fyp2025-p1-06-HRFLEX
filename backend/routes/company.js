const express = require("express");
const company = express.Router();


const initalData = require("../controller/company/initaldata_controller");
const company_profile = require("../controller/company/profile_controller");
const attendance = require("../controller/user/attendance");
const notification = require("../controller/user/notification");
const dashboard = require("../controller/user/dashBoard_company_data");
const locnotification = require("../controller/user/notification_controller");

// api to set inital data of company
company.post('/api/company-inital-config', initalData.companyInitalData);
company.post('/api/company_profile', company_profile.company_profile);
company.put('/api/company_profile_update', company_profile.company_profile_update);
company.get('/api/get_all_profiles/:companyId', company_profile.getAllProfiles);
company.post('/api/get-profiles/:companyId', company_profile.getProfilesByIds);


//attendance
company.get('/api/all_locations/:company_id', attendance.all_locations);
company.post('/api/start_attendance', attendance.start_attendance);
company.post('/api/clockIn', attendance.clock_in);
company.post('/api/clockOut', attendance.clock_out);
company.post('/api/breakIn', attendance.break_in);
company.post('/api/breakOut', attendance.break_out);
company.post('/api/get_attendance_by_shif', attendance.getAttendanceByShift);
company.post('/api/AttendanceisOpen', attendance.isAttendaceStarted);
company.get('/api/getAttendaceRecord/:employee_id', attendance.getAttedanceRecord);
company.get('/api/getAllAttendanceRecord/:shift_id', attendance.getAllAttendanceRecord);
company.post('/api/getAllRecordByDate', attendance.getAllRecordByDate);
company.post('/api/attendance/daily-report', attendance.daily_report);

// notifications
company.put('/api/setNotificationId', notification.setNotificationId);

// dashboard data
company.get('/api/get_company_dashBoard_data/:companyId', dashboard.get_company_dashBoard_data);


// notification
company.post('/api/create_notificaition', locnotification.post_notification);
company.get('/api/get_notificaiton/:userId', locnotification.get_all_notification);
company.put('/api/mark_notification_read/:id', locnotification.mark_notification_read);



module.exports = company;