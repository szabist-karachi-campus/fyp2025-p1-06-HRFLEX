const express = require('express');
const router = express.Router();
const Notification = require('../../models/notification');

// GET all notifications for user
module.exports.get_all_notification = async (req, res) => {
  try {
    const notifs = await Notification.find({ userId: req.params.userId }).sort({ timestamp: -1 });
    return res.status(200).json(notifs);
  } catch (e) {
    console.log(`get all notification error  ${e}`);
    return res.status(500).json({ "error": "Server error" });
  }
}

// POST new notification
module.exports.post_notification = async (req, res) => {
  try {
    const notif = await Notification.create(req.body);
    return res.status(200).json(notif);
  } catch (e) {
    console.log(`create notification error  ${e}`);
    return res.status(500).json({ "error": "Server error" });
  }
}


module.exports.mark_notification_read = async (req, res) => {
  try {
    await Notification.findByIdAndUpdate(req.params.id, { isRead: true });
    return res.status(200).json({ success: true });
  } catch (e) {
    console.log(`mark notification read error  ${e}`);
    return res.status(500).json({ "error": "Server error" });
  }
}

