const express = require("express");
const authRouter = express.Router();

const company = require("../controller/company/userAuth_controller");
const employee = require("../controller/employee/employeeAuth_controller");
const user = require("../controller/user/forgot_password");
const testApi = require("../controller/test_api");
const otpApi = require("../controller/user/otp");
// module.exports.ip="192.168.100.89";
// export const lh = "localhost";

// Company signUp  
authRouter.post("/api/signUp", company.signUp);

// email verfication
authRouter.get("/api/verified", company.verified);

// sign in company
authRouter.post("/api/signIn", company.signIn);

// employee create by user
authRouter.post("/api/employeeCreate", employee.employeeCreate);

// employee sign in
authRouter.post("/api/employeeSignIn", employee.employeeSignIn);

// forgotPassword
authRouter.post("/api/forgotPassword", user.forgotPassword);

// otp verification of forgot password
authRouter.post("/api/otpVerfication", user.optVerification);

// google signUP Company
authRouter.post("/api/google-SignUp", company.googleAuthSignUp);

// google sign in 
authRouter.post("/api/googel-SignIn", company.googleAuthSignIn);
authRouter.post("/api/remove_playerId_employee/:employeeId", company.removePlayerId);
authRouter.post("/api/remove_playerId_Company/:companyId", company.removeCompanyPlayerId);


authRouter.post("/api/generateOtp", otpApi.generateOtp);
authRouter.post("/api/verifyOtp", otpApi.verifyOtp);



// --------------------------------------------------------------------------------------------------------- 
authRouter.post("/api/companyData", testApi.companyDataTest);
authRouter.post("/api/test", testApi.test);
authRouter.post("/api/testNotification",testApi.notificationTest);



module.exports = authRouter;