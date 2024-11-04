const bcryptjs = require("bcryptjs");
const nodemailer = require("nodemailer");
const dotenv = require("dotenv");

const HR = require("../models/hr");
const user = require("../models/user");


dotenv.config();

const sentPasswordtoEmail = async (email, username, password, companyname) => {

    try {

        const transporter = nodemailer.createTransport({
            host: 'smtp.gmail.com',
            auth: {
                user: process.env.APPEMAIL,
                pass: process.env.APPPASSWORD
            }
        });

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: `Welcome to ${companyname}`,
            text: `Dear ${username},

            Congratulations on being appointed as an HR at ${companyname}!.
            
            To help you get started, Download HRflex app and sign In with your email with the provided password:
            
            - **Password**: ${password}
            
            Once you login, You have to change your password.
            
            Best Regards,  
            HRFlex Team`
        }


        transporter.sendMail(mailOptions, function (error, info) {
            if (error) {
                console.log(error)
            } else {
                console.log("Email has sent: ", info.response);
            }

        });

        // res.status(201).json({
        //     msg: "Password has been sent",
        // });

    } catch (e) {
        console.log(e.message);
    }

}

module.exports.createHR = async (req, res) => {

    try {

        const { email, username, Companyname } = req.body;

        const generatePassword = Math.random().toString(36).slice(-8);

        const hashpassword = await bcryptjs.hash(generatePassword, 8);

        let newHR = new HR({
            email: email,
            username: username,
            password: hashpassword,
            ofCompany: Companyname,
        });

        newHR = await newHR.save();
        res.json(newHR);

        if (newHR) {
            sentPasswordtoEmail(email, username, generatePassword, Companyname);
        }

    } catch (error) {
        res.status(500).json({
            error: error
        });
    }

}

