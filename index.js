const express = require("express");
const app = express();
const mongoose = require("mongoose");
const cors = require("cors")
const authRouter = require("./routes/emailAuth");
const company = require("./routes/company");
const employee = require("./routes/employee");
const http = require("http");
const {setupWebSocket} = require("./utils/websocket");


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



const DB = "mongodb+srv://shaheerprojectsflutter:Others123@cluster0.nclbc.mongodb.net/HRFlex-DataBase?retryWrites=true&w=majority&appName=HRFlex";

mongoose.connect(DB).then((req, res) => {
    console.log("connnected to Database");
}).catch((error) => {
    console.log("error", error);
});


const server = http.createServer(app);
setupWebSocket(server);

server.listen(PORT, () => {
    console.log(`server started at ${PORT}`);
})

// app.listen(PORT, () => {
//     console.log(`server started at ${PORT}`);
// })