const bcryptjs = require("bcryptjs");
const nodemailer = require("nodemailer");
const dotenv = require("dotenv");
const HR = require("../models/hr");
const Company = require("../models/user");

dotenv.config();

const Employee = require("../models/employee");

// const employeePasswordtoEmail = async (employeeName, email,designation,department,joinedAt,company)
const employeePasswordtoEmail = async (employeeName, email, password, designation, company) => {

    try {

        const transpoter = nodemailer.createTransport({

            host: 'smtp.gmail.com',
            auth: {
                user: process.env.APPEMAIL,
                pass: process.env.APPPASSWORD
            }
        });

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: "Verfication Mail",
            text: `Dear ${employeeName},

            Congratulation on begin appointed as a ${designation} in ${company}.

            To help you get started with HRFlex, Download HRFlex App and sign In with your email and provided password:

            Password: ${password}

            Best Regards,  
            HRFlex Team`
        }

        transpoter.sendMail(mailOptions, function (error, info) {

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

module.exports.employeeSignIn = async (req, res) => {
    console.log(req.body);
    try {

        const { employeeName, email, gender, joinedAt, designation, department, company } = req.body;

        const isEmployeeExist = await Employee.findOne({ email });
        const isHrExist = await HR.findOne({ email });
        const isOwnerExist = await Company.findOne({ email });

        if (isEmployeeExist && isHrExist && isOwnerExist) {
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
            });

            created = await newEmployee.save();
            res.status(200).json(created);
            employeePasswordtoEmail(employeeName, email, generatePassword, designation, company);

        }

    } catch (e) {
        res.status(500).json({ error: e.message });
    }
}