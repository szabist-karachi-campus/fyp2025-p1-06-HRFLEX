const bcryptjs = require("bcryptjs");
const nodemailer = require("nodemailer");
const dotenv = require("dotenv");
const Company = require("../../models/company");
const transporter = require("../../config/nodemailer");

dotenv.config();

const Employee = require("../../models/employee");
const e = require("express");


const employeePasswordtoEmail = async (employeeName, email, password, designation, company) => {

    try {
        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: `Welcome to ${company}`,
            text: `Dear ${employeeName},

Congratulations on being appointed as a ${designation} in ${company}.

To help you get started with HRFlex, Download HRFlex App and sign In with your email and provided password:

Password: ${password}

Once you login, You have to change your password.

Best Regards,  
HRFlex Support Team`
        }

        transporter.sendMail(mailOptions, function (error, info) {

            if (error) {
                console.log(error);
            } else {
                console.log("Email has been sented to employee: ", info);
            }
        });



    } catch (e) {

        console.log("error: ", e);
    }

}

module.exports.employeeCreate = async (req, res) => {
    try {

        const { employeeName, email, gender, joinedAt, designation, department, company, role } = req.body;

        const isEmployeeExist = await Employee.findOne({ email });
        const isOwnerExist = await Company.findOne({ email });

        if (isEmployeeExist || isOwnerExist) {
            return res.status(400).json({ error_msg: "User already exist" });
        } else {

            const generatePassword = Math.random().toString(36).slice(-8);
            const hashedPassword = await bcryptjs.hash(generatePassword, 8);

            let newEmployee = new Employee({
                employeeName: employeeName,
                email: email,
                password: hashedPassword,
                gender: gender,
                joinedAt: joinedAt,
                designation: designation,
                department: department,
                company: company,
                role: role
            });

            created = await newEmployee.save();

            res.status(200).json({ msg: "Employee Created" });
            employeePasswordtoEmail(employeeName, email, generatePassword, designation, company);

        }

    } catch (e) {
        res.status(500).json({ error: e.message });
    }
}


module.exports.employeeSignIn = async (req, res) => {
    const { email, password } = req.body;

    try {

        const employee = await Employee.findOne({ email });
        if (!employee) {
            return res.status(404).json({ error: "Employee not exist" });
        }

        const isMatched = await bcryptjs.compare(password, employee.password);

        if (!isMatched) {
            return res.status(401).json({ error: "wrong credentials" });
        }

        res.status(200).json({ success: "loged In", data: employee });

    } catch (error) {

    }
}