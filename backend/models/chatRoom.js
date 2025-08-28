const mongoose = require("mongoose");

const chatRoomSchema = new mongoose.Schema({
  name: {
    type: String,
    required: function () {
      return this.isGroup;
    },
  },
  participants: [{ type: mongoose.Schema.Types.ObjectId, ref: "Employees" }],
  company: { type: String, required: true },
  createdBy: { type: mongoose.Schema.Types.ObjectId, ref: "Employees" },
  isGroup: { type: Boolean, default: false },
  monitoredBy: [{ type: mongoose.Schema.Types.ObjectId, ref: 'Company' }], 
  createdAt: { type: Date, default: Date.now },
});

module.exports = mongoose.model("ChatRoom", chatRoomSchema);
