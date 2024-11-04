const express = require("express");
const authRouter = express.Router();

const emailAuthController = require("../controller/emailAuth_controller");
const hrEmailAuth = require("../controller/createHR_controller");
const employeeEmailAuth = require("../controller/employeeAuth_controller");

// signUp route 
authRouter.post("/api/signUp", emailAuthController.signUp);

// email verfication
authRouter.get("/api/verified", emailAuthController.verified);

// sign in company
authRouter.post("/api/signIn", emailAuthController.signIn);

// hr signIn
authRouter.post("/api/hrSignIn", hrEmailAuth.createHR);

// employee SignIn
authRouter.post("/api/employeeSignIn", employeeEmailAuth.employeeSignIn);

module.exports = authRouter;