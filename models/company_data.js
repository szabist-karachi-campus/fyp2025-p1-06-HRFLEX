const mongoose = require("mongoose");

let shiftSchema = mongoose.Schema({
    "shift_title": {
        type: String,
        require: true,
    },
    "start_at": {
        type: Date,
        required: true
    },
    "end_at": {
        type: Date,
        required: true
    },
});

let locationSchema = mongoose.Schema({

    "google_address": {
        type: String,
        require: true,
        trim: true
    },
    "address": {
        type: String,
        require: true,
        trime: true
    },
    "addressTitle": {
        type: "String",
        require: true,
    },
    "coordinates": {
        "longitude": {
            type: Number,
            require: true
        },
        "latitude": {
            type: Number,
            require: true
        },
    },
    "range": {
        type: Number,
        require: true,
    },
    "shifts": [shiftSchema],

    "isDefault": {
        type: Boolean,
        require: true,
    }

})

let companyDataSchema = mongoose.Schema({
    "company_id": { type: String, required: true, unique: true, },
    "company_info": {
        "company_name": {
            type: String,
            required: true
        },
        "industry": {
            type: String,
            required: true
        },
        "starting_date": {
            type: Date,
            required: true,
            unique: true
        },
        "registeredIn": {
            type: String,
            required: true,
        },
    },
    "locations": [locationSchema],
})

module.exports = mongoose.model("Company_info", companyDataSchema);