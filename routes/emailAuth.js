const express = require("express");
const authRouter = express.Router();

const userAuthController = require("../controller/userAuth_controller");
const employeeEmailAuth = require("../controller/employeeAuth_controller");
const forgotPasswordAuth = require("../controller/forgot_password");

// module.exports.ip="192.168.100.89";
// export const lh = "localhost";

// Company signUp  
authRouter.post("/api/signUp", userAuthController.signUp);

// email verfication
authRouter.get("/api/verified", userAuthController.verified);

// sign in company
authRouter.post("/api/signIn", userAuthController.signIn);

// employee create by user
authRouter.post("/api/employeeCreate", employeeEmailAuth.employeeCreate);

// employee sign in
authRouter.post("/api/employeeSignIn", employeeEmailAuth.employeeSignIn);

// forgotPassword
authRouter.post("/api/forgotPassword",forgotPasswordAuth.forgotPassword);

// otp verification of forgot password
authRouter.post("/api/otpVerfication",forgotPasswordAuth.optVerification);

// google signUP Company
authRouter.post("/api/googel-SignUp",userAuthController.googleAuthSignUp);

// google sign in 
authRouter.post("/api/googel-SignIn",userAuthController.googleAuthSignIn);



module.exports = authRouter;