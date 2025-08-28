
const User = require("../../models/company");
const companyProfile = require("../../models/company_profile");
const bcryptjs = require("bcryptjs");
const nodemailer = require("nodemailer")
const dotenv = require("dotenv");
const transporter = require("../../config/nodemailer");
const IP = process.env.IP;
const jwt = require("jsonwebtoken")
const mongoose = require("mongoose");
const { OAuth2Client } = require("google-auth-library")
const  Employees  = require("../../models/employee");

dotenv.config();

const client = new OAuth2Client(process.env.GOOGLE_CLIENT_ID);



// email verification link sending function
const sendVerificationEmail = async (name, email, user_id) => {
    try {
        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: "Verfication Mail",
            html: `<p>Hello, ${name} click <a href="http://${IP}:${process.env.PORT}/api/verified?id=${user_id}"> here </a> to verify your email.</p>`
        }
        transporter.sendMail(mailOptions, function (error, info) {
            if (error) {
                console.log(error);
            } else {
                console.log("Email has sent: ", info.response);
            }
        });

    } catch (e) {
        console.log(e.message);
    }
}

// api to company signUp
module.exports.signUp = async (req, res) => {

    try {
        const { Companyname, email, password } = req.body;
        const extistingUser = await User.findOne({ email });

        if (extistingUser) {
            return res.status(400).json({ error_msg: "User already exist" });
        } else {
            const hasedPassword = await bcryptjs.hash(password, 8);
            let user = new User({
                Companyname,
                email,
                password: hasedPassword,
            });
            created = await user.save();
            if (created) {
                sendVerificationEmail(Companyname, email, user._id);
                return res.status(200).json({ status: "success", data: user });
            }

        }

    } catch (e) {
        res.status(500).json({ error: e.message });
    }
}

// api to verify user
module.exports.verified = async (req, res) => {

    try {

        const user = await User.findOne({ _id: req.query.id });

        if (user.isVerified == true) {
            console.log("expired");
            res.render("verfication-link-expired.ejs");
        }

        else {
            const updatedInfo = await User.updateOne({ _id: req.query.id }, { $set: { isVerified: true } });

            res.render("email-verified.ejs");
        }


    } catch (error) {
        console.log(error);
    }

}

// api to conmpany sign in
module.exports.signIn = async (req, res) => {


    const { email, password } = req.body;

    try {

        const existingUser = await User.findOne({ email: email });

        if (existingUser) {
            const isMatched = await bcryptjs.compare(password, existingUser.password)

            if (isMatched) {
                if (existingUser.isVerified == false) {
                    return res.status(201).json({
                        msg: "you are not verified",
                    })
                }
                const companypro = await companyProfile.findOne({ company_id: new mongoose.Types.ObjectId(existingUser._id) });
                return res.status(200).json({
                    data: existingUser,
                    profile: companypro,
                    msg: "You are logedIn"
                })
            } else {
                return res.status(401).json({
                    msg: "Wrong Credentials!"
                })
            }
        } else {
            return res.status(404).json({
                msg: "User dont Exist!"
            });
        }

    } catch (error) {
        console.log(error);
        res.status(500).json({ message: "Server error" });
    }

}



module.exports.googleAuthSignUp = async (req, res) => {
    try {
        const { token } = req.body;
        const ticket = await client.verifyIdToken({
            idToken: token,
            audience: process.env.GOOGLE_CLIENT_ID,
        });
        const payload = ticket.getPayload();
        const { email, name, sub: googleId } = payload;
        let user = await User.findOne({ email });
        if (!user) {
            user = new User({
                Companyname: name,
                email: email,
                googleId: googleId
            })
            await user.save();
            return res.status(200).json({ message: "success", user: user });
        } else {
            return res.status(400).json({ message: "already exits" });
        }
    } catch (e) {
        console.log(`error ${e}`);
        return res.status(500).json({ error: "server error" });
    }
}


module.exports.googleAuthSignIn = async (req, res) => {
    try {

        const { token } = req.body;
        const ticket = await client.verifyIdToken({
            idToken: token,
            audience: process.env.GOOGLE_CLIENT_ID,
        })

        const payload = ticket.getPayload();
        const { email, name, sub: googleId } = payload;

        let user = await User.findOne({ email, googleId });

        if (user) {
            const companypro = await companyProfile.findOne({ company_id: new mongoose.Types.ObjectId(user._id) });
            res.status(200).json({ message: "success", user: user, profile: companypro });
        } else if (!user) {
            res.status(400).json({ message: 'user not found' });
        } else {
            res.status(404).json({ message: "something went wrong" });
        }



    } catch (e) {

        res.status(500).json({ error: `something went wrong: ${e}` })

    }
}


module.exports.removePlayerId = async (req, res) => {
    try {
        const { employeeId } = req.params;

        if (!employeeId) {
            return res.status(404).json({ message: 'employee  not found' });
        }

        const updatedEmployee = await Employees.findByIdAndUpdate(
            employeeId,
            { playerId: null },
            { new: true }
        );

        if (!updatedEmployee) {
            return res.status(404).json({ message: 'Employee not found.' });
        }
        return res.status(200).json({ success: true })


    } catch (e) {
        res.status(500).json({ error: `something went wrong: ${e}` })

    }
}

module.exports.removeCompanyPlayerId = async (req, res) => {
    try {
        const { companyId } = req.params;

        if (!companyId) {
            return res.status(404).json({ message: 'employee  not found' });
        }

        await User.findByIdAndUpdate(
            companyId,
            { playerId: null }, // This is now correct
        );

        return res.status(200).json({ success: true })



    } catch (e) {
        res.status(500).json({ error: `something went wrong: ${e}` })

    }
}

