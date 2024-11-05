const express = require("express");
const authRouter = express.Router();

const userAuthController = require("../controller/userAuth_controller");
const employeeEmailAuth = require("../controller/employeeAuth_controller");
const forgotPasswordAuth = require("../controller/forgot_password");

// signUp route 
authRouter.post("/api/signUp", userAuthController.signUp);

// email verfication
authRouter.get("/api/verified", userAuthController.verified);

// sign in company
authRouter.post("/api/signIn", userAuthController.signIn);

// employee SignIn
authRouter.post("/api/employeeCreate", employeeEmailAuth.employeeCreate);

// forgotPassword
authRouter.post("/api/forgotPassword",forgotPasswordAuth.forgotPassword)

module.exports = authRouter;