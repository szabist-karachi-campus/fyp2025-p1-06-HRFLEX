const mongoose = require("mongoose");

let Employee = mongoose.Schema({

    "employeeName": {
        type: String,
        require: true,
    },
    "email": {
        type: String,
        require: true,
    },
    "password": {
        type: String,
        require: true,
    },
    "gender": {
        type: String,
        require: true,
    },
    "joinedAt": {
        type: String,
        require: true,
    },
    "designation": {
        type: String,
        require: true,
    },
    "department": {
        type: String,
        require: true,
    },
    "company": {
        type: String,
        require: true,
    },

    "otp": { type: String,default:null },

    "otpExpiry": { type: Date, default: null},

    "createdAt": {
        type: Date,
        default: Date.now,
    },
    "initalSetup": {
        type: Boolean,
        default: false,
    },
    "role": {
        type: String,
        require:true,
    }
});

module.exports = mongoose.model("Employees", Employee);