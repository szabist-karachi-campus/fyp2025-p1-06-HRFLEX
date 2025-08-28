const express = require('express');
const router = express.Router();
const ChatRoom = require('../models/chatRoom');
const Employee = require('../models/employee');
const Message = require('../models/message');
const { sendProfileNotification } = require("../controller/user/notification");


router.post('/create', async (req, res) => {
  const { name, participantIds, company_id, creatorId, isGroup } = req.body;

  try {
    // Validate participants
    const employees = await Employee.find({ _id: { $in: participantIds }, company_id });
    if (employees.length !== participantIds.length) {
      return res.status(400).json({ msg: 'Invalid participants' });
    }

    // Prevent duplicate 1-to-1 rooms
    if (!isGroup && participantIds.length === 2) {
      const existingRoom = await ChatRoom.findOne({
        isGroup: false,
        participants: { $all: participantIds },
      });
      if (existingRoom) {
        return res.status(200).json(existingRoom);
      }
    }

    // Generate dynamic name for 1-to-1 chat
    let finalRoomName = null;
    if (!isGroup && participantIds.length === 2) {
      const names = employees.map(emp => emp.employeeName).sort(); // alphabetical
      finalRoomName = `${names[0]}-${names[1]}`; // e.g., Alice-Bob
    }

    // Create room
    const room = new ChatRoom({
      name: isGroup ? name : finalRoomName,
      participants: participantIds,
      company: company_id,
      createdBy: creatorId,
      monitoredBy: [company_id],
      isGroup,
    });
    await room.save();



    if (room.isGroup == true) {
      const employees = await Employee.find({
        _id: { $in: room.participants },
        playerId: { $ne: null } // only those with playerId
      });

      // 3. Extract playerIds
      const playerIds = employees.map(emp => emp.playerId);
      if (playerIds.length > 0) {
        const creator = await Employee.findById(creatorId);
        console.log(playerIds);
        console.log(creator.role);
        await sendProfileNotification(
          playerIds,
          "Channel Created",
          `${room.name} created by ${creator.employeeName}`,
          room._id,
          `/one_to_one_chat_screen`,
          creator.role,
          null
        );
      }
    }

    res.status(201).json(room);
  } catch (error) {
    console.error('Room creation failed:', error);
    res.status(500).json({ msg: 'Error creating chat room' });
  }
});


// Add participant
router.put('/:roomId/add-participant', async (req, res) => {
  const { employeeId } = req.body;
  try {
    const room = await ChatRoom.findById(req.params.roomId);
    if (!room) return res.status(404).json({ msg: 'Room not found' });

    if (!room.participants.includes(employeeId)) {
      room.participants.push(employeeId);
      await room.save();
    }

    res.json(room);
  } catch (err) {
    res.status(500).json({ msg: 'Error adding participant' });
  }
});

// Remove participant
router.put('/:roomId/remove-participant', async (req, res) => {
  const { employeeId } = req.body;
  try {
    const room = await ChatRoom.findById(req.params.roomId);
    if (!room) return res.status(404).json({ msg: 'Room not found' });

    room.participants = room.participants.filter(id => id.toString() !== employeeId);
    await room.save();

    res.json(room);
  } catch (err) {
    res.status(500).json({ msg: 'Error removing participant' });
  }
});


// GET all messages for a room
router.get('/:roomId/fetchMessages', async (req, res) => {
  const { roomId } = req.params;

  // 1. Validate `roomId`
  if (!roomId) {
    return res.status(400).json({ msg: 'Invalid or missing room ID' });
  }

  try {
    // 2. Fetch messages sorted by time
    const messages = await Message.find({ roomId }).sort({ timestamp: 1 });

    // 3. Optional: Return empty if no messages found
    if (!messages.length) {
      return res.status(200).json([]);
    }

    // 4. Success
    return res.status(200).json(messages);
  } catch (error) {
    console.error('Error fetching messages:', error.message);
    return res.status(500).json({ msg: 'Failed to fetch messages', error: error.message });
  }
});


// GET all chat rooms for a company where the user is a participant
router.get('/filterByCompanyAndUser', async (req, res) => {
  const { companyId, userId } = req.query;

  // 1. Validate inputs
  if (!companyId || !userId) {
    return res.status(400).json({ msg: 'Missing companyId or userId' });
  }

  try {
    // 2. Find chat rooms matching both criteria
    const chatRooms = await ChatRoom.find({
      company: companyId,
      participants: userId, // Mongoose handles ObjectId matching
      isGroup: true,
    });

    // 3. Return results
    return res.status(200).json(chatRooms);
  } catch (error) {
    console.error('Error fetching chat rooms:', error.message);
    return res.status(500).json({ msg: 'Failed to fetch chat rooms', error: error.message });
  }
});


router.get('/getAllRoomsForModerator/:companyId', async (req, res) => {
  try {

    const { companyId } = req.params;

    if (!companyId) {
      return res.status(400).json({ msg: 'Missing companyId' });

    }
    const chatRooms = await ChatRoom.find({ monitoredBy: companyId });
    return res.status(200).json(chatRooms);

  } catch (e) {
    console.error('Error fetching chat rooms:', e.message);
    return res.status(500).json({ msg: 'Failed to fetch chat rooms', error: e.message });
  }
});

router.get('/getChatRoomById/:roomId', async (req, res) => {

  try {

    const { roomId } = req.params;

    if (!roomId) {
      return res.status(404).json({ error: "Room not found!" });
    }
    const room = await ChatRoom.findById(roomId);
    if (room) {
      return res.status(200).json(room);

    }

  } catch (e) {
    console.error('Error fetching Room:', e.message);
    return res.status(500).json({ msg: 'Failed to get room', error: e.message });
  }

});


module.exports = router;
