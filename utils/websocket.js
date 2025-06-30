// const WebSocket = require("ws");

// let clients = {}; // Store active HRs

// const setupWebSocket = (server) => {    

//     const wss = new WebSocket.Server({ server });

//     wss.on("connection", (ws) => {

//         console.log("New HR connected");

//         ws.on("message", (message) => {
//             const data = JSON.parse(message);
            
//             console.log("Received message:", data); // Log the whole message
//             console.log("hrId:", data.hrId); // Log the hrId
        
//             if (data.hrId) {
//                 clients[data.hrId] = ws;
//                 console.log(`Added client with hrId: ${data.hrId}`);
//                 console.log(`clients -> ${clients[data.hrId]}`)
//             } else {
//                 console.log("hrId not found in message");
//             }
//         });
        


//         ws.on("close", () => {

//             console.log("HR disconnected");
//             Object.keys(clients).forEach((key) => {
//                 if (clients[key] === ws) delete clients[key];
//             });
//         });
//     });

//     return { wss, clients };
// };

// module.exports = { setupWebSocket, clients };
