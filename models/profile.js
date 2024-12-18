const mongoose = require("mongoose");

const ProfileSchema = new mongoose.Schema({
  job_title: { type: String, required: true, trim: true },
  job_description: { type: String, required: true, trim: true }
});

const OverviewSchema = new mongoose.Schema({
  employee_id: { type: String, required: true, unique: true, trim: true },
  phone_no: { type: String, required: true, trim: true },
  email: { type: String, required: true, unique: true, trim: true, lowercase: true },
  birthday: { type: Date, required: true },
  gender: { type: String, enum: ["male", "female", "other"], required: true, trim: true },
  address: { type: String, required: true, trim: true },
  skills: { type: [String], required: true }
});

const WorkSchema = new mongoose.Schema({
  title: { type: String, required: true, trim: true },
  company: { type: String, required: true, trim: true },
  job_type: { type: String, required: true, trim: true },
  starting_date: { type: Date, required: true },
  ending_date: { type: Date, required: true },
  job_location: { type: String, required: true, trim: true }
});

const EducationSchema = new mongoose.Schema({
  institute: { type: String, required: true, trim: true },
  degree_name: { type: String, required: true, trim: true },
  field_of_study: { type: String, required: true, trim: true },
  starting_date: { type: Date, required: true },
  ending_date: { type: Date, required: true }
});

const CertificationSchema = new mongoose.Schema({
  name: { type: String, required: true, trim: true },
  issuing_organization: { type: String, required: true, trim: true },
  issue_date: { type: Date, required: true },
  expiration_date: { type: Date },
  credential_id: { type: String, trim: true },
  credential_url: { type: String, trim: true }
});

const ExperienceSchema = new mongoose.Schema({
  work_experience: [WorkSchema],
  education: [EducationSchema],
  certifications: [CertificationSchema]
});

const EmployeeSchema = new mongoose.Schema({
  profile: ProfileSchema,
  overview: OverviewSchema,
  experience: ExperienceSchema
});

module.exports = mongoose.model("Profile", profile);
