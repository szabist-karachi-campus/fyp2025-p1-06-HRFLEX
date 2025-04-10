const mongoose = require("mongoose");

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
    isStarted: {
        type: Boolean,
        default: false,
    },
    starting_date: {
        type: Date,
        
    }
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
        required: true,
    },
});

// Company Schema
let companyDataSchema = mongoose.Schema({
    company_id: {
        type: String,
        required: true,
        unique: true,
    },
    company_info: {
        company_name: {
            type: String,
            required: true,
        },
        industry: {
            type: String,
            required: true,
        },
        starting_date: {
            type: Date,
            required: true,
        },
        registeredIn: {
            type: String,
            required: true,
        },
    },
    locations: [locationSchema],
});

module.exports = mongoose.model("CompanyInfo", companyDataSchema);



