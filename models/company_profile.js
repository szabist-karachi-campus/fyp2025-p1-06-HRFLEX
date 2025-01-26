const mongoose = require('mongoose');

// Shift Schema
let shiftSchema = mongoose.Schema({
    shift_title: {
        type: String,
        required: true,
    },
    start_at: {
        type: Date,
        required: true,
    },
    end_at: {
        type: Date,
        required: true,
    },
    break_start_at: {
        type: Date,
        required: true,
    },
    break_end_at: {
        type: Date,
        required: true,
    },
    total_working_hours: {
        type: String,
        required: true,
    },
    total_break_time: {
        type: String,
        required: true,
    },
});

// Location Schema
let locationSchema = mongoose.Schema({
    google_address: {
        type: String,
        required: true,
        trim: true,
    },
    address: {
        type: String,
        required: true,
        trim: true,
    },
    addressTitle: {
        type: String,
        required: true,
    },
    coordinates: {
        longitude: {
            type: Number,
            required: true,
        },
        latitude: {
            type: Number,
            required: true,
        },
    },
    range: {
        type: Number,
        required: true,
    },
    shifts: [shiftSchema],
    isDefault: {
        type: Boolean,
    },
});


const companyprofileschema = new mongoose.Schema({
  company_id: {
    type: String,
    required: true,
    unique: true,
  },
  company_name: {
    type: String,
    required: true,
  },
  company_image_url: {
    type: String,
  },
  company_slogan: {
    type: String,
    default: '',
  },
  company_created_at: {
    type: Date,
    required: true,
  },
  company_overview: {
    type: String,
    default: '',
  },
  company_website: {
    type: String,
    default: '',
  },
  company_phone: {
    type: String,
    default: '',
  },
  company_email: {
    type: String,
    default: '',
    required: true,
  },
  company_industry: {
    type: String,
    default: '',
  },
  company_size_min: {
    type: String,
  },
  company_size_max: {
    type: String,
  },
  head_quarters: {
    type: String,
    default: '',
  },
  company_linkedin_link: {
    type: String,
    default: '',
  },
  company_github_link: {
    type: String,
    default: '',
  },
  company_facebook_link: {
    type: String,
    default: '',
  },
  company_twitter_link: {
    type: String,
    default: '',
  },
  company_instagram_link: {
    type: String,
    default: '',
  },
  locations: {
    type: [locationSchema],
    default: [],
  },
});

// Compile the schema into a model
const CompanyProfile = mongoose.model('CompanyProfile', companyprofileschema);

module.exports = CompanyProfile;
