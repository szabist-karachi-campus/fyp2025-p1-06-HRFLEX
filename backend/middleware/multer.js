const multer = require('multer');
const path = require('path');

// Configure multer for temporary storage
const storage = multer.diskStorage({

    // destination: (req, file, cb) => {
    //     cb(null, 'uploads/'); // Temporary folder
    // },

    filename: (req, file, cb) => {
        cb(null, `${Date.now()}-${file.originalname}`);
    },
});



// // Filter for image files
// const fileFilter = (req, file, cb) => {
//     const allowedFileTypes = /jpeg|jpg|png/;
//     const mimetype = allowedFileTypes.test(file.mimetype);
//     const extname = allowedFileTypes.test(path.extname(file.originalname).toLowerCase());

//     if (mimetype && extname) {
//         return cb(null, true);
//     }
//     cb(new Error('Only image files are allowed!'));
// };

const fileFilter = (req, file, cb) => {
    const allowedExtensions = ['.jpeg', '.jpg', '.png'];
    if (!allowedExtensions.includes(path.extname(file.originalname))) {
      return cb(new Error('Invalid file type. Only .pem, .crt, .key files are allowed.'));
    }
    cb(null, true);
  };

const upload = multer({
    storage,
    fileFilter,
});

module.exports = upload;
