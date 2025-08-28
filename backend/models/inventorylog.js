const mongoose = require("mongoose");

const inventoryLogSchema = new mongoose.Schema({
    inventoryId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Inventory",
        required: true
    },
    action: {
        type: String,
        enum: ["available", "assigned", "damaged", "disposed", 'lost'],
        required: true
    },
    performedBy: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Employee", // or "Admin" if you have separate roles/models
        required: true
    },
    note: {
        type: String,
        default: ""
    },
    createdAt: {
        type: Date,
        default: Date.now
    }
});

module.exports = mongoose.model("InventoryLog", inventoryLogSchema);
