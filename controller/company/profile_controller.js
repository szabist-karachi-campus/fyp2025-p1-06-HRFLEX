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

module.exports.company_profile_update = async (req, res) => {
    try {

        const comprofile = new companyProfile(req.body);

        companyId = comprofile.company_id;

        const isExist = await companyProfile.findOne({ company_id: companyId });

        if (isExist) {
            const updateProfile = await companyProfile.findOneAndUpdate(
                { 'company_id': companyId }, // Query
                { $set : req.body }, // Only update the provided fields
                { new: true, runValidators: true } // Options: return updated document and validate
            );
            res.status(200).json({ status: "success" });
        } else {

            res.status(404).json({ status: "success" });
        }



    } catch (e) {
        res.status(500).json({ error: e.message });

    }
}