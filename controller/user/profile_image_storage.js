const express = require('express');
const router = express.Router();
const multer = require('../../middleware/multer'); 
const User = require('./models/User'); 

// Profile Image Upload Endpoint
router.post('/upload-profile-image', multer.single('profileImage'), async (req, res) => {
    try {
        const { userId } = req.body; // Assuming the user ID is passed in the request
        const imageUrl = req.file.path; // Cloudinary URL from multer

        // Update the user's profile image in the database
        const user = await User.findByIdAndUpdate(
            userId,
            { profileImage: imageUrl },
            { new: true }
        );

        res.status(200).json({
            success: true,
            message: 'Profile image uploaded successfully!',
            data: user,
        });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
});

module.exports = router;
