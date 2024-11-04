const User = require("../models/user");
const bcryptjs = require("bcryptjs");
const nodemailer = require("nodemailer")
const dotenv = require("dotenv");

dotenv.config();

// email verification link sending function
const sendVerificationEmail = async (name, email, user_id) => {
    console.log(process.env.APPEMAIL);
    console.log(process.env.APPPASSWORD);

    try {

        const transporter = nodemailer.createTransport({
            host: 'smtp.gmail.com',
            // port: 465,
            // secure: true,
            // requireTLS: true,
            auth: {
                user: process.env.APPEMAIL,
                pass: process.env.APPPASSWORD
            }
        });

        const mailOptions = {
            from: "hrflex.noreply@gmail.com",
            to: email,
            subject: "Verfication Mail",
            html: `<p>Hello, ${name} click <a href="http://192.168.0.104:3000/api/verified?id=${user_id}"> here </a> to verify your email.</p>`
        }
        transporter.sendMail(mailOptions, function (error, info) {
            if (error) {
                console.log(error)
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
        const extistingUser = await User.findOne({ email: email });

        if (extistingUser) {
            return res.status(400).json({ error_msg: "User already exist" });
        } else {
            const hasedPassword = await bcryptjs.hash(password, 8);
            let user = new User({
                Companyname,
                email,
                password: hasedPassword,
            });
            user = await user.save();
            res.json(user);

            if (user) {
                sendVerificationEmail(Companyname, email, user._id);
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

            console.log(updatedInfo);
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

        const existingUser = await User.findOne({ email })

        if (existingUser) {
            const isMatched = await bcryptjs.compare(password, existingUser.password);

            if (isMatched) {
                if (existingUser.isVerified == false) {
                    return res.status(201).json({
                        msg: "you are not verified",
                    })
                }
                return res.status(200).json({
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
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }

}



