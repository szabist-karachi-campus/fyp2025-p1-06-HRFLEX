const mongoose = require("mongoose");
const companyProfile = require("../../models/company_profile");


module.exports.company_profile = async (req, res) => {

    try {
        const comprofile = new companyProfile(req.body);
        const savedCompany = await comprofile.save();
        res.status(200).json({ "status": "200", "data": savedCompany });
    } catch (e) {
        res.status(400).json({ message: e.message });
    }
}