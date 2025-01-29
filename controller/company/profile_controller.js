const mongoose = require("mongoose");
const companyProfile = require("../../models/company_profile");
const employeeProfile = require("../../models/profile");
const Employee = require("../../models/employee");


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
                { $set: req.body }, // Only update the provided fields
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

module.exports.getAllProfiles = async (req, res) => {
    const { companyId } = req.params;

    try {
        // Step 1: Fetch all employees belonging to the specified company
        const employees = await Employee.find({ company_id: companyId });

        if (employees.length === 0) {
            return res.status(404).json({
                message: `No employees found for company_id: ${companyId}`,
            });
        }

        // Step 2: Extract employee_ids from the employees
        const employeeIds = employees.map((emp) => emp._id);

        // Step 3: Fetch profiles for these employee_ids
        const profiles = await employeeProfile.find({
            "overview.employee_id": { $in: employeeIds },
        });

        if (profiles.length === 0) {
            return res.status(404).json({
                message: `No profiles found for company_id: ${companyId}`,
            });
        }

        // Return the profiles
        res.status(200).json({
            success: true,
            count: profiles.length,
            profiles,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({
            success: false,
            message: "Internal Server Error",
            error: error.message,
        });
    }

}