const cloudinary = require('cloudinary').v2;
const dotenv = require("dotenv");

dotenv.config();

cloudinary.config({
  cloud_name: dotenv.CLOUDINARY_NAME,
  api_key: dotenv.CLOUDINARY_API_KEY,
  api_secret: dotenv.CLOUDINARY_API_SECRET,
});

module.exports = cloudinary;
