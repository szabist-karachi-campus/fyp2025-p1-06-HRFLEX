const express = require("express");
const app = express();
const mongoose = require("mongoose");
const authRouter = require("./routes/emailAuth");

const PORT = process.env.PORT | 3000;

app.set('view engine','ejs');
app.set('views','./views');


// middleware 
app.use(express.json());
app.use(express.urlencoded({
    extended: true,
}))

app.use(authRouter);

const DB = "mongodb+srv://shaheerprojectsflutter:Others123@cluster0.nclbc.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0";

mongoose.connect(DB).then((req, res) => {
    console.log("connnected to Database");
}).catch((error) => {
    console.log("error",error);
});

app.listen(PORT,'0.0.0.0', () => {
    console.log(`server started at ${PORT}`);
})