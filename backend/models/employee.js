const mongoose = require("mongoose");

let Employee = mongoose.Schema({

    "employeeName": { type: String, require: true },
    "email": { type: String, require: true },
    "password": { type: String, require: true },
    "gender": { type: String, require: true },
    "joinedAt": { type: String, require: true },
    "designation": { type: String, require: true },
    "department": { type: String, require: true },
    "company": { type: String, require: true },
    "company_id": { type: String, require: true },
    "createdAt": { type: Date, default: Date.now },
    "initalSetup": { type: Boolean, default: false },
    "role": { type: String, require: true },

    "assigned_location_name": { type: String, require: true },
    "assigned_location_id": { type: String, require: true, },

    "coordinates": {
        "longitude": { type: Number, required: true },
        "latitude": { type: Number, required: true },
    },

    "assigned_shift_name": { type: String, require: true },
    "assigned_shift_id": { type: String, require: true },
    "playerId": { type: String }
});

module.exports = mongoose.models.Employees || mongoose.model("Employees", Employee);
