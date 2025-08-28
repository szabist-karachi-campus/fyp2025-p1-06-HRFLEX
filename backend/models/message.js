const mongoose = require('mongoose');

const messageSchema = new mongoose.Schema({
    roomId: { type: mongoose.Schema.Types.ObjectId, ref: 'ChatRoom' },
    sender: { type: mongoose.Schema.Types.ObjectId, ref: 'Employees' },
    senderImgUrl: { type: String, default: null },
    content: String,
    mediaUrl: String,
    type: { type: String, enum: ['text', 'image', 'video', 'file'], default: 'text' },
    timestamp: { type: Date, default: Date.now },
});

module.exports = mongoose.model('Message', messageSchema);
