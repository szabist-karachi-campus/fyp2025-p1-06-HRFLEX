const cron = require('node-cron');
const { mark_absentees_by_shift } = require('../controller/user/attendance');

// function startAttendanceCron() {
//     cron.schedule('* * * * *', async () => {
//         console.log('Test Run: Absentee check running at', new Date().toLocaleString());
//         await mark_absentees_by_shift();
//     });

// }


// it will run in every 30 mins
function startAttendanceCron() {
    cron.schedule('*/30 * * * 1-5', async () => {
        console.log('Test Run: Absentee check running at', new Date().toLocaleString());
        await mark_absentees_by_shift();
    });

}



module.exports = { startAttendanceCron };