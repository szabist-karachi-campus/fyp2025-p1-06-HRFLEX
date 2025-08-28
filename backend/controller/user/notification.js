const axios = require('axios');
const dotenv = require('dotenv');
const Employee = require('../../models/employee');
const company = require('../../models/company');
dotenv.config();


  // console.log(process.env.ONESIGNAL_APP_ID);
  console.log(`key ${process.env.ONESIGNAL_REST_API_KEY}`);


const sendBasicNotification = async (playerIds, title, message, imageUrl = null) => {
  const notificationPayload = {
    app_id: process.env.ONESIGNAL_APP_ID,
    include_player_ids: Array.isArray(playerIds) ? playerIds : [playerIds],
    headings: { en: title },
    contents: { en: message },
    ...(imageUrl && { big_picture: imageUrl }) // Only include if image exists
  };

  try {
    const response = await axios.post('https://onesignal.com/api/v1/notifications', notificationPayload, {
      headers: {
        Authorization: `key ${process.env.ONESIGNAL_REST_API_KEY}`,
        'Content-Type': 'application/json',
      },
    });

    console.log('Notification sent', response.data);
  } catch (error) {
    console.error('Error sending notification', error.response?.data || error.message);
  }
  // }
};

const sendProfileNotification = async (playerId, title, message, username, targetScreen = "home", role, profile = "null") => {


  const notificationPayload = {
    app_id: process.env.ONESIGNAL_APP_ID,
    include_player_ids: playerId,
    headings: { en: title },
    contents: { en: message },
    data: {
      username: username,
      profile_image: profile,
      targetScreen: targetScreen,
      role: role,

    }

  };

  try {
    const response = await axios.post('https://onesignal.com/api/v1/notifications', notificationPayload, {
      headers: {
        Authorization: `key ${process.env.ONESIGNAL_REST_API_KEY}`,
        'Content-Type': 'application/json',
      },
    });

    console.log('Notification sent', response.data);
  } catch (error) {
    console.error('Error sending notification', error.response?.data || error.message);
  }
}

module.exports = { sendBasicNotification, sendProfileNotification };

module.exports.setNotificationId = async (req, res) => {
  const { userId, playerId, role } = req.body;

  try {

    if (role === "emp") {
      await Employee.findByIdAndUpdate(userId, { playerId });
      return res.status(200).json({ message: 'Player Id updated' });
    } else if (role === "comp") {
      await company.findByIdAndUpdate(userId, { playerId });
      return res.status(200).json({ message: 'Player Id updated' });
    }



  } catch (e) {
    res.status(500).json({ message: `Error updating Player ${e}` });
  }
}


