const multer = require('multer');
const { CloudinaryStorage } = require('multer-storage-cloudinary');
const cloudinary = require('../utils/cloudinary');

const storage = new CloudinaryStorage({
    cloudinary: cloudinary,
    params: {
        folder: 'hrflex_profile_images', // Folder in Cloudinary
        allowed_formats: ['jpg', 'jpeg', 'png'], // Allow only specific formats
        transformation: [{ width: 500, height: 500, crop: 'limit' }], // Resize if needed
    },
});

const upload = multer({ storage });

module.exports = upload;
