const express = require("express");
const company = express.Router();

const initalData = require("../controller/company/initaldata_controller");

// api to set inital data of company
company.post('/api/company-inital-config',initalData.companyInitalData);


module.exports = company;