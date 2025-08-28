const express = require("express");
const app = express();
const mongoose = require("mongoose");
const cors = require("cors")
const authRouter = require("./routes/emailAuth");
const company = require("./routes/company");
const employee = require("./routes/employee");
const inventory = require("./routes/inventory");
const ticket = require("./routes/ticketing");
const http = require("http");
const { startAttendanceCron } = require('./config/cronJon_markAbsent');
const mediaRoutes = require('./routes/mediaRoutes');
const chatRoomRoutes = require('./routes/chatRoom');
const socketHandler = require('./socket/socketHandler');
const socketIo = require("socket.io");



const PORT = process.env.PORT;

app.set('view engine', 'ejs');
app.set('views', './views');


// middleware 
app.use(express.json());
app.use(express.urlencoded({
    extended: true,
}));
app.use(cors());

app.use(employee);
app.use(authRouter);
app.use(company);
app.use(inventory);
app.use(ticket);
app.use('/api/media', mediaRoutes);
app.use('/api/chatrooms', chatRoomRoutes);

const DB = `mongodb+srv://${process.env.DBUSERNAME}:${process.env.DBPASSWORD}@cluster0.nclbc.mongodb.net/HRFlex-DataBase?retryWrites=true&w=majority&appName=HRFlex`;

mongoose.connect(DB).then((req, res) => {
    console.log("connnected to Database");
}).catch((error) => {
    console.log("error", error);
});


const server = http.createServer(app);

const io = socketIo(server, {
    cors: {
        origin: "*", // allow all origins (adjust in prod)
    }
});

// Initialize socket server
socketHandler(io);


server.listen(PORT, () => {
    console.log(`server started at ${PORT}`);
    startAttendanceCron();
})
