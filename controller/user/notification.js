const express = require('express');
const axios = require('axios');
const dotenv = require('dotenv');
const OneSignal = require('onesignal-node');

// Initialize dotenv to load environment variables from the .env file
dotenv.config();

const client = new OneSignal.Client(process.env.APP_ID, process.env.APP_REST_API_KEY);

// const sendNotification = async (message, targetSegments, additionalData) => {
//     const notification = {
//       contents: {
//         en: message,
//       },
//       included_segments: targetSegments,  // Can be HR, Employee, or custom segments
//       data: additionalData,  // Include any extra data (e.g., leave request details, task details)
//     };
  
//     try {
//       const response = await client.createNotification(notification);
//       console.log('Notification sent successfully:', response);
//     } catch (error) {
//       console.error('Error sending notification:', error);
//     }
//   };

// module.exports = { sendNotification };



const sendNotificationToPlayer = async (playerId, message) => {
    const notificationPayload = {
        app_id: process.env.APP_ID,  // Replace with your OneSignal App ID
        contents: { "en": message },      // The message content
        include_player_ids: [playerId],   // The player ID to send the notification to
    };

    try {
        const response = await axios.post('https://onesignal.com/api/v1/notifications', notificationPayload, {
            headers: {
                'Content-Type': 'application/json; charset=utf-8',
                'Authorization': `Basic ${process.env.APP_REST_API_KEY}`  // Replace with your OneSignal REST API Key
            }
        });

        console.log('Notification sent successfully:', response.data);
    } catch (error) {
        console.error('Error sending notification:', error.response ? error.response.data : error.message);
    }
};

// Example usage
// const playerId = "3e8c18f3-7a00-46d2-9a01-7dbd83537af1"; // Replace with your target player ID
// const message = "You have a new leave request to review.";
// sendNotificationToPlayer(playerId, message);



module.exports.setNotificationId = async (req, res) => {
    const { userId, playerId } = req.body;

    try {

        await Employee.findByIdAndUpdate(userId, { playerId });
        return res.status(200).json({ message: 'Player Id updated' });

    } catch (e) {
        res.status(500).json({ message: `Error updating Player ${e}` });
    }
}


const checkPlayerSubscription = async () => {
    const url = `https://onesignal.com/api/v1/players/3e8c18f3-7a00-46d2-9a01-7dbd83537af1?app_id=${process.env.APP_ID}`;
    console.log(url);
    try {
        const response = await axios.get(url, {
            headers: {
                'Authorization': `Basic ${process.env.APP_REST_API_KEY}`
            }
        });
        console.log('Player Subscription Details:', response.data);
    } catch (error) {
        console.error('Error fetching player details:', error.response ? error.response.data : error.message);
    }
};

// const playerId1 = "3e8c18f3-7a00-46d2-9a01-7dbd83537af1"; 

checkPlayerSubscription();