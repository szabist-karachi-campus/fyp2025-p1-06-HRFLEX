const Message = require('../models/message');
const ChatRoom = require('../models/chatRoom');
const Employee = require('../models/employee');
const Profile = require('../models/profile');
const axios = require('axios');
const { sendProfileNotification } = require("../controller/user/notification");

require('dotenv').config();


const activeUsersInRoom = {}; // { roomId: Set of userIds }

module.exports = (io) => {
  io.on('connection', (socket) => {
    console.log('Socket connected: ' + socket.id);

    // Join Room with userId
    socket.on('join_room', ({ roomId, userId }) => {
      socket.join(roomId);

      if (!activeUsersInRoom[roomId]) {
        activeUsersInRoom[roomId] = new Set();
      }

      activeUsersInRoom[roomId].add(userId);

      // Store room and user on socket for cleanup
      socket.data = { roomId, userId };

      console.log(`User ${userId} joined room ${roomId}`);
    });

    // Send Message
    socket.on('send_message', async (data) => {
      const { roomId, sender, content, type, mediaUrl } = data;

      try {
        const emp = await Employee.findById(sender);
        const profile = await Profile.findOne({ 'overview.employee_id': sender });
        if (!emp || !profile) return;

        const senderImgUrl = profile.profile.profile_image;
        const room = await ChatRoom.findById(roomId);
        if (!room) return;

        const isMember = room.participants.some(id => id.toString() === sender);
        if (!isMember) return;

        const message = new Message({ roomId, sender, senderImgUrl, content, type, mediaUrl });

        io.to(roomId).emit('receive_message', message);

        // Get the other participant (1-to-1 chat)
        const receiverId = room.participants.find(id => id.toString() !== sender)?.toString();

        const isReceiverInRoom = activeUsersInRoom[roomId]?.has(receiverId);

        const recId = await Employee.findById(receiverId);

        console.log(`other user ${recId.playerId}`);

        if (!isReceiverInRoom) {
          await sendProfileNotification([recId.playerId], 'New Message', `${emp.employeeName} send you message`, recId.employeeName, "/one_to_one_chat_screen", emp.role,);
          // console.log(`$Notification sent to ${recId.employeeName}`);

        }

        await message.save();

      } catch (error) {
        console.error('Message error:', error);
      }
    });

    // Company join (for monitoring)
    socket.on('companyJoin', async (companyId) => {
      const rooms = await ChatRoom.find({ monitoredBy: companyId });

      rooms.forEach((room) => {
        socket.join(room._id.toString());
      });

      console.log(`Company ${companyId} joined ${rooms.length} rooms`);
    });

    // Disconnect
    socket.on('disconnect', () => {
      console.log('Disconnected: ' + socket.id);

      const { roomId, userId } = socket.data || {};
      if (roomId && userId && activeUsersInRoom[roomId]) {
        activeUsersInRoom[roomId].delete(userId);

        if (activeUsersInRoom[roomId].size === 0) {
          delete activeUsersInRoom[roomId];
        }
      }
    });
  });
};
