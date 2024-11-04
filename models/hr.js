const mongoose = require("mongoose");

let HR = mongoose.Schema({

    "email": {
        type: String,
        require: true
    },

    "username": {
        type: String,
        require: true,
    },

    "password": {
        type: String,
        require: true
    },

    "ofCompany": {
        type: String,
        require: true,
    },

    "createdAt": {
        type: Date,
        default: Date.now,
    },

    "initalSetup": {
        type: Boolean,
        default: false,
    }

});

module.exports = mongoose.model("HRs", HR);