const mongoose = require("mongoose");

const taskSchema = new mongoose.Schema({
    companyId: { type: String, default: "", required: true },
    createdById: { type: String, default: "", required: true },
    assignedEmployeesId: [
        { type: mongoose.Schema.Types.ObjectId, ref: "Employee", required: true }
    ],
    isCompleted: { type: Boolean, required: true, default: false },
    totalEdits: { type: Number, default: 0 },
    projectName: { type: String, required: true },
    taskAlltitle: [{ type: String }],
    taskAllDescription: [{ type: String }],
    taskAllDateEdited: [{ type: Date }],
    priority: {
        type: String,
        enum: ["Low", "Medium", "High"],
        required: true,
        default: 'medium'
    },
    progressPercentage: { type: Number, default: 0 }
});

module.exports = mongoose.model("Task", taskSchema);
