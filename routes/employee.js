const express = require("express");
const employee = express.Router();
const empProfile = require("../controller/employee/profile");
const profileController = require('../controller/user/image_upload');
const upload = require('../middleware/multer');
const leaveRequest = require("../controller/employee/emplyoyee_leave_request");


employee.post("/api/empProfile", empProfile.empProfile);

// profile image upload
employee.post('/api/upload-profile-image', upload.single('profileImage'), profileController.uploadProfileImage);
employee.post('/api/leave_request', leaveRequest.leave_request);


module.exports = employee;