const express = require("express");
const employee = express.Router();
const empProfile = require("../controller/employee/profile");
const profileController = require('../controller/user/image_upload');
const upload = require('../middleware/multer');



employee.post("/api/empProfile", empProfile.empProfile);

// profile image upload
employee.post('/api/upload-profile-image', upload.single('profileImage'), profileController.uploadProfileImage);


module.exports = employee;