const express = require('express');
const multer = require('multer');
const { CloudinaryStorage } = require('multer-storage-cloudinary');
const cloudinary = require('../utils/cloudinary');

const router = express.Router();



const allowedFormats = [
  'jpg',
  'jpeg',
  'png',
  'pdf',
  'mp4',
  'doc',
  'docx',
  'xls',
  'xlsx',
  'ppt',
  'pptx',
  'txt',
];

// Cloudinary storage setup
const storage = new CloudinaryStorage(
  {

    cloudinary: cloudinary,
    params: async (req, file) => {
      const ext = file.originalname.split('.').pop();
      const isDocument = ['doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt'].includes(ext);

      return {
        folder: 'chat_media',
        public_id: `${Date.now()}-${file.originalname.replace(/\s+/g, '-')}`,
        resource_type: isDocument ? 'raw' : 'auto',
      };
    }
  });
const fileFilter = (req, file, cb) => {
  const allowedMimeTypes = [
    'image/jpeg',
    'image/png',
    'application/pdf',
    'video/mp4',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.ms-excel',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'application/vnd.ms-powerpoint',
    'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'text/plain',
    'application/octet-stream',
  ];



  if (allowedMimeTypes.includes(file.mimetype)) {
    cb(null, true);
  } else {
    cb(new Error(`Unsupported file type: ${file.mimetype}`), false);
  }
};


// Multer middleware
const upload = multer({
  storage,
  fileFilter,
  // limits: {
  //   fileSize: 15 * 1024 * 1024, // Limit: 15MB
  // },
});

// Upload endpoint
router.post('/upload', upload.single('mediaUrl'), (req, res) => {
  console.log("FIELD NAME:", req.file?.fieldname); //  add this line

  try {
    if (!req.file || !req.file.path) {
      return res.status(400).json({ msg: 'No file uploaded' });
    }

    return res.status(200).json({
      url: req.file.path,
      type: req.file.mimetype,
      originalName: req.file.originalname,
    });
  } catch (err) {
    console.error('Upload failed:', err.message);
    return res.status(500).json({
      msg: 'File upload failed',
      error: err.message,
    });
  }
});

module.exports = router;
