const express = require('express');
const User = require("../../models/company");
const bcryptjs = require("bcryptjs");
const Employee = require("../../models/employee");
const transporter = require('../../config/nodemailer');
const crypto = require("crypto");

const OTP = require("../../models/otp");


const otpVerficationEmail = (otp, email, res) => {

    try {

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: `OTP Verfication Email`,
            text: `Dear User,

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


const passwordAfterOtpVerfication = (email, name, password, res) => {

    try {

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: `Email Verified`,
            text: `Dear ${name},

Congratulations! Your email verification was successful. To access your account, use the following auto-generated password:

Password: ${password}

Thank you,
HRFlex Support Team`

        }

        transporter.sendMail(mailOptions, function (error, info) {
            if (error) {
                return res.status(500).json({ message: 'Error sending email', error });
            }
            return res.status(200).json({ message: 'password sent to email' });
        });

    } catch (error) {
        console.log(error);
    }

}

module.exports.generateOtp = async (req, res) => {

    try {
        const { email } = req.body;

        const employee = await Employee.findOne({ email });
        const user = await User.findOne({ email });

        if (!employee && !user) {
            return res.status(404).json({ msg: "User not found" });
        }
        const otp = crypto.randomInt(1000, 9999).toString(); // Generate a 4-digit OTP

        const newOtp = new OTP({
            email,
            otp,
        });

        await newOtp.save();
        otpVerficationEmail(otp, email, res);
        return res.status(200).json({ message: 'OTP sent to user' });

    } catch (e) {
        res.status(500).json({ message: 'Server error', error: e });
    }

}

module.exports.verifyOtp = async (req, res) => {
    try {

        const { email, otp } = req.body;

        console.log(email);
        console.log(otp);

        const company = await User.findOne({ email });
        const employee = await Employee.findOne({ email });

        if (!company && !employee) {
            return res.status(404).json({ error: "No user found" });
        }

        const user = await OTP.findOne({ email });
        if (!user) {
            return res.status(404).json({ msg: "OTP Expired" });
        }

        console.log(user.otp);

        if (user.otp !== otp) {
            return res.status(401).json({ error: "otp not match" });
        }

        if (user.otpExpire < Date.now()) {
            return res.status(403).json({ error: "otp Expired" });
        }

        const generatePassword = Math.random().toString(36).slice(-8);
        const hashedPassword = await bcryptjs.hash(generatePassword, 8);

        if (!employee) {
            company.password = hashedPassword;
            await company.save();

            passwordAfterOtpVerfication(email, company.Companyname, generatePassword, res);
            return res.status(200).json({ success: "otp verified", 'role': 'user' });
        }

        if (!company) {
            employee.password = hashedPassword;
            await employee.save();

            passwordAfterOtpVerfication(email, employee.employeeName, generatePassword, res);
            return res.status(200).json({ success: "otp verified", 'role': 'employee' });
        }



    } catch (e) {

    }
}