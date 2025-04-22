const nodemailer = require('nodemailer');
const dotenv = require("dotenv");

dotenv.config();

const transporter = nodemailer.createTransport({
  host: 'smtp.gmail.com',
  port: 465, // try port 465 for SSL
  secure: true,
  auth: {
      user: process.env.APPEMAIL,
      pass: process.env.APPPASSWORD
  }
});
module.exports = transporter;


