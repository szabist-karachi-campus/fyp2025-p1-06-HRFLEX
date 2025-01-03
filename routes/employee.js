const express = require("express");
const employee = express.Router();
const empProfile = require("../controller/employee/profile");


employee.post("/api/empProfile",empProfile.empProfile);


module.exports = employee;