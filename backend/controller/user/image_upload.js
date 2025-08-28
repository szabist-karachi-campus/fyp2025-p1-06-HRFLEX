const Profile = require('../../models/profile');
const cloudinary = require('../../utils/cloudinary');
const Employee = require('../../models/employee');
const User = require('../../models/company');
const CompanyProfile = require("../../models/company_profile");

// Profile Image Upload Controller
exports.uploadProfileImage = async (req, res) => {
  try {
    const { userId } = req.body;
    const file = req.file; // Multer's file object

    if (!file) {
      return res.status(400).json({ success: false, message: 'No file uploaded' });
    }

    const employee = await Employee.findOne({ '_id': userId });
    const company = await User.findOne({ '_id': userId });

    if (employee) {
      const folderPath = `hrflex/${employee.company}/employees`;

      // Upload image to Cloudinary
      const result = await cloudinary.uploader.upload(file.path, {
        public_id: employee._id,
        folder: folderPath,
        use_filename: true,
        overwrite: true,
        unique_filename: false,
      });

      // Update the user's profile image in the database
      const user = await Profile.findOneAndUpdate(
        { 'overview.employee_id': userId },
        { 'profile.profile_image': result.secure_url }, // Update the nested field
        { new: true }// Save the Cloudinary URL in the database

      );

      return res.status(200).json({
        success: true,
        message: 'Profile image uploaded successfully!',
        url: result.secure_url,
      });
    } else if (company) {

      const folderPath = `hrflex/${company._id}/company`;

      // Upload image to Cloudinary
      const result = await cloudinary.uploader.upload(file.path, {
        folder: folderPath, // Optional folder name in Cloudinary
        use_filename: true,
        unique_filename: false,
      });

      // Update the user's profile image in the database
      const user = await CompanyProfile.findOneAndUpdate(
        { 'company_id': userId },
        { 'company_image_url': result.secure_url }, // Update the nested field
        { new: true }// Save the Cloudinary URL in the database

      );

      res.status(200).json({
        success: true,
        message: 'Profile image uploaded successfully!',
        url: result.secure_url,
      });

    }

    if (!employee && !company) {
      return res.status(404).json({ success: false, message: 'User not found' });
    }


  } catch (error) {
    res.status(500).json({ success: false, message: error });
  }
};

exports.uploadInventoryImage = async (req, res) => {
  try {
    const { userId } = req.body;
    const file = req.file;

    if (!file) {
      return res.status(400).json({ success: false, message: 'No file uploaded' });
    }

    // Await admin lookup
    const admin = await Employee.findOne({ role: 'admin', _id: userId });

    if (!admin) {
      return res.status(404).json({ success: false, message: 'Admin not found' });
    }

    const folderPath = `hrflex/${admin.company}/Inventory`;

    // Upload image to Cloudinary
    const result = await cloudinary.uploader.upload(file.path, {
      public_id: admin._id.toString(),
      folder: folderPath,
      use_filename: true,
      overwrite: true,
      unique_filename: false,
    });

    res.status(200).json({
      success: true,
      message: 'Inventory Image uploaded successfully!',
      url: result.secure_url,
    });

  } catch (e) {
    console.log(`[Upload Inventory Image] ${e}`);
    return res.status(500).json({ success: false, message: e.message });
  }
};
