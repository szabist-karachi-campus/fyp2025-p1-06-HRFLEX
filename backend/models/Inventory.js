const mongoose = require("mongoose");

const inventorySchema = new mongoose.Schema({
    ItemName: {
        type: String,
        required: true,
        trim: true
    },
    ItemImage: {
        type: String,
        default: null
    },
    category: {
        type: String,
        required: true
    },
    description: {
        type: String
    },
    quantity: {
        type: Number,
        required: true,
        min: 0
    },
    serialNumber: {
        type: String,
        unique: true,
        sparse: true, // allows multiple documents to omit this field
        trim: true
    },
    purchaseDate: {
        type: Date,
        default: Date.now
    },
    status: {
        type: String,
        enum: ["available", "assigned", "damaged", "disposed", 'lost'],
        default: "available"
    },
    assignedTo: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Employee",
        default: null
    },
    assignedHistory: [
        {
            employee: {
                type: mongoose.Schema.Types.ObjectId,
                ref: "Employee"
            },
            assignedAt: {
                type: Date,
                default: Date.now
            },
            returnedAt: {
                type: Date,
                default: null
            }
        }
    ],
    addedBy: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Employee",
        required: true
    },
    companyId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Company",
        required: true
    }
}, {
    timestamps: true // adds createdAt and updatedAt fields
});

module.exports = mongoose.model("Inventory", inventorySchema);
