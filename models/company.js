const mongoose = require("mongoose");

let User = mongoose.Schema({

    "Companyname": {
        type: String,
        required: true,
    },
    "email": {
        type: String,
        unique: true,
        required: true,
    },
    "password": {
        type: String,
        required: function () {
            return !this.googleId; // Password is required only if Google Sign-In is not used
        },
    },

    "googleId": {
        type: String,
        required: function () {
            return !this.password; // googleId is required only if Email Sign-In is not used
        },
    },

    "isInitalSetup": {
        type: Boolean,
        default: false,
    },

    "isVerified": {
        type: Boolean,
        required: function () {
            return !this.googleId; // isVerified applies only to Email Sign-In
        },
        default: false,
    },

    "createdAt": {
        type: Date,
        default: Date.now,
    },
    "playerId": {
        type: String,
    }
});

module.exports = mongoose.model("Company", User);