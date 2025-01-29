const mongoose = require("mongoose");


const ProfileSchema = new mongoose.Schema({
    job_title: { type: String, trim: true, default: "" },
    job_description: { type: String, trim: true, default: "" },
    joining_date: { type: Date, required: true },
    profile_image: { type: String, trim: true, default: "" },
});

const OverviewSchema = new mongoose.Schema({
    employee_id: { type: String, unique: true, trim: true },
    name: { type: String, trim: true, default: "" },
    phone_no: { type: String, trim: true, default: "" },
    email: { type: String, unique: true, trim: true, lowercase: true, default: "" },
    birthday: { type: String, default: "" },
    gender: { type: String, enum: ["male", "female", "other"], trim: true, default: "other" },
    address: { type: String, trim: true, default: "" },
    skills: { type: [String], default: [] }, // Default to an empty array
});

const WorkSchema = new mongoose.Schema({
    title: { type: String, trim: true, default: "" },
    company: { type: String, trim: true, default: "" },
    job_type: { type: String, trim: true, default: "" },
    starting_date: { type: Date, required: true },
    ending_date: { type: Date, required: true },
    job_location: { type: String, trim: true, default: "" },
});

const EducationSchema = new mongoose.Schema({
    institute: { type: String, trim: true, default: "" },
    degree_name: { type: String, trim: true, default: "" },
    field_of_study: { type: String, trim: true, default: "" },
    starting_date: { type: Date, required: true },
    ending_date: { type: Date, required: true },
});

const ExperienceSchema = new mongoose.Schema({
    work_experience: { type: [WorkSchema], default: [] }, // Default to an empty array
    education: { type: [EducationSchema], default: [] },  // Default to an empty array
});

const empProfile = new mongoose.Schema({
    profile: { type: ProfileSchema, default: {} }, // Default to an empty object
    overview: { type: OverviewSchema, default: {} }, // Default to an empty object
    experience: { type: ExperienceSchema, default: { work_experience: [], education: [] } }, // Default to an empty structure
});

module.exports = mongoose.model("Profile", empProfile);
