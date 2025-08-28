const mongoose = require("mongoose");
const companyData = require("../../models/company_data");
const company = require("../../models/company");


module.exports.companyInitalData = async (req, res) => {
    try {

        const { company_id, company_info, locations } = req.body;

        const newcompanyData = new companyData({
            company_id,
            company_info,
            locations,
        });

        console.log(locations.shifts);

        const savedCompanyData = await newcompanyData.save();
        const isupdated = await company.updateOne({ _id: company_id }, { $set: { isInitalSetup: true } });

        if (savedCompanyData && isupdated) {
            res.status(200).json({ message: "success" });
        } else {
            res.status(400).json({ message: `something went wrong : ${e}` });
        }

    } catch (e) {

        console.log(e);
        res.status(500).json({ message: `server error : ${e}` });


    }
}