const { Mongoose } = require("mongoose");
const empprofile = require("../../models/profile");
const employee = require("../../models/employee");
const Employee = require("../../models/employee");


module.exports.empProfile = async (req, res) => {
    try {

        const { profile, overview, experience } = req.body;

        console.log(req.body);

        const id = overview.employee_id;
        const isExists = await employee.findOne({ _id: id });

        if (isExists) {
            console.log(true);
            const empProfile = empprofile({
                profile, overview, experience
            }
            );
            const updateEmpProfile = await empprofile.findOneAndUpdate(
                { 'overview.employee_id': id }, // Query
                { profile, overview, experience }, // Only update the provided fields
                { new: true, runValidators: true } // Options: return updated document and validate
            );
            res.status(200).json({ success: updateEmpProfile });
        } else {
            res.status(404).json({ error: "User Not Found" });
        }
    } catch (e) {
        res.status(500).json({ error: e.message });
    }
}

module.exports.allEmpProfile = async (req, res) => {

    const { companyId } = req.params;

    try {

        const employees = await Employee.find({ company_id: companyId });

        if (employees.length === 0) {
            return res.status(404).json({
                message: `No employees found for company_id: ${companyId}`,
            });
        }

        res.status(200).json({
            success: "success",
            data: employees
        })




    } catch (e) {
        res.status(500).json({ error: e.message });
    }
}