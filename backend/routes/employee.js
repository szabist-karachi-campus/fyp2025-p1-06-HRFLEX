const express = require("express");
const employee = express.Router();
const empProfile = require("../controller/employee/profile");
const profileController = require('../controller/user/image_upload');
const upload = require('../middleware/multer');
const leaveRequest = require("../controller/employee/emplyoyee_leave_request");
const task = require("../controller/user/task");


employee.post("/api/empProfile", empProfile.empProfile);

// profile image upload
employee.post('/api/upload-profile-image', upload.single('profileImage'), profileController.uploadProfileImage);
employee.post('/api/leave_request', leaveRequest.leave_request);
employee.post('/api/get_specific_employee_requests', leaveRequest.get_specific_employee_requests);
employee.post('/api/get_all_requests', leaveRequest.get_all_leaves);
employee.post('/api/approve_or_reject_leave', leaveRequest.approve_or_reject_leave);
employee.get('/api/all_employee/:companyId', empProfile.allEmpProfile);

// Tasks
employee.post('/api/add_task', task.add_task);
employee.put('/api/edit_task/:id', task.edit_task);
employee.delete('/api/delete_task/:id', task.delete_task);
employee.get('/api/get_all_tasks/:id', task.getAllTasks);
employee.get('/api/get_all_emp_tasks/:id/:compId', task.getEmployeeTasks);



module.exports = employee;