const express = require("express");
const company = express.Router();

const initalData = require("../controller/company/initaldata_controller");
const company_profile = require("../controller/company/profile_controller");

// api to set inital data of company
company.post('/api/company-inital-config',initalData.companyInitalData);
company.post('/api/company_profile',company_profile.company_profile);
company.put('/api/company_profile_update',company_profile.company_profile_update);
company.get('/api/get_all_profiles/:companyId',company_profile.getAllProfiles);


module.exports = company;