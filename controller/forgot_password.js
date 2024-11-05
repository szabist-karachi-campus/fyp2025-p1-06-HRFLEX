const express = require('express');
// const router = express.Router();
const User = require('../models/user');
const Employee = require("../models/employee");
const transporter = require('../config/nodemailer');
const crypto = require("crypto");

const otpVerficationEmail = (otp, email, name, res) => {

    try {

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: `OTP Verfication Email`,
            text: `Dear ${name},

We received a request to reset the password for your HRFlex account. Please use the following One-Time Password (OTP) to complete the reset process:

OTP: ${otp}

This OTP is valid for the next 5 minutes. Enter this code in the password reset screen to set a new password.

If you did not request a password reset, please ignore this email.

Thank you,
HRFlex Support Team`

        }

        transporter.sendMail(mailOptions, function (error, info) {
            if (error) {
                return res.status(500).json({ message: 'Error sending email', error });
            }
            res.status(200).json({ message: 'OTP sent to email' });
        });

    } catch (error) {
        console.log(error);
    }

}


module.exports.forgotPassword = async (req, res) => {

    try {

        const { email } = req.body;

        const employee = await Employee.findOne({ email });
        const user = await User.findOne({ email });

        if (!employee && !user) {
            return res.status(404).json({ msg: "User not found" });
        }
        const otp = crypto.randomInt(1000, 9999).toString();

        const otpExpiry = new Date(Date.now() + 5 * 60 * 1000);

        if (!employee) {
            user.otp = otp;
            user.otpExpiry = otpExpiry;
            await user.save();
            otpVerficationEmail(otp, user.email, user.Companyname, res);
            return res.status(200).json({ message: 'OTP sent to user' });
        } else {
            employee.otp = otp;
            employee.otpExpiry = otpExpiry;
            await employee.save();
            otpVerficationEmail(otp, employee.email, employee.employeeName, res);
            return res.status(200).json({ message: 'OTP sent to employee' });
        }

        

    } catch (error) {
        res.status(500).json({ message: 'Server error', error });
    }
}