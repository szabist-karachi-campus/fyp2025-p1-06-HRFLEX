const nodemailer = require('nodemailer');
const Employee = require('../../models/employee');
const transporter = require("../../config/nodemailer");
const LeaveStatus = require("../../models/leave");
const Company = require("../../models/company");
const { clients } = require("../../utils/websocket");
const { sendNotification } = require("../user/notification");

// Function to send leave request email
const sendLeaveRequestEmail = async (employeeId, leaveDetails) => {
    try {
        // Fetch employee details from your database
        const employee = await Employee.findById(employeeId);

        if (!employee) {
            throw new Error('Employee not found');
        }

        const company_id = employee.company_id;  // Assuming companyName exists in Employee model

        // Find HR email by searching HR model using the companyName
        const hr = await Employee.findOne({ company_id: company_id, role: 'hr' });

        if (!hr || !hr.email) {
            throw new Error('HR email not found for this company');
        }

        const hrEmail = hr.email;  // Get HR's email

        // Create the email content
        const subject = `Leave Request from ${employee.employeeName}`;
        const content = `
        <h3>Leave Request</h3>
        <p><strong>Employee Name:</strong> ${employee.employeeName}</p>
        <p><strong>Employee Email:</strong> ${employee.email}</p>
        <p><strong>Leave Details:</strong> ${leaveDetails}</p>
      `;

        // Set the mail options using employee's email
        const mailOptions = {
            from: employee.email,  // Send from employee's email address
            to: hrEmail,  // Send to HR's email
            subject: subject,
            html: content,
        };

        // Send email
        await transporter.sendMail(mailOptions);
        console.log(`Leave request sent from ${employee.email} to ${hrEmail}`);
    } catch (error) {
        console.error('Error sending leave request email:', error);
        throw error;
    }
};

module.exports = { sendLeaveRequestEmail };



module.exports.leave_request = async (req, res) => {
    try {
        const { employeeId, leaveDetails, time } = req.body;

        // Validate input
        if (!employeeId || !leaveDetails) {
            return res.status(400).send({ error: 'Missing required fields: employeeId or leaveDetails' });
        }

        // Fetch the employee
        const employee = await Employee.findById(employeeId);
        if (!employee) {
            return res.status(404).send({ error: 'Employee not found' });
        }

        // Fetch the company
        if (!employee.company_id) {
            return res.status(400).send({ error: 'Employee does not have a valid company ID' });
        }

        const company = await Company.findById(employee.company_id);
        if (!company) {
            return res.status(404).send({ error: 'Company not found for the given company ID' });
        }

        // Fetch the HR of the company
        const hr = await Employee.findOne({ company_id: employee.company_id, role: 'hr' });
        if (!hr) {
            return res.status(404).send({ error: 'HR not found for the given company' });
        }

        // Create leave status document
        const leaveStatus = new LeaveStatus({
            request_sent_at: time,
            sender_employee_id: employee._id,
            sender_employee_email: employee.email,
            company_id: company._id,
            company_email: company.email,
            receiver_hr_email: hr.email,
            receiver_hr_id: hr._id,
            sender_employee_name: employee.employeeName,
            leave_details: leaveDetails,
            leave_status: 'pending', // Default leave status
        });

        // Save the leave status and send an email
        const created = await leaveStatus.save();


        hrId = (hr._id).toString();
        if (created) {
            await sendLeaveRequestEmail(employeeId, leaveDetails);


            console.log(clients[hrId]);

            if (clients[hrId]) {
                clients[hrId].send(
                    JSON.stringify({
                        type: "leave_request",
                        message: `New leave request from ${employee.employeeName}`,
                        leaveDetails,
                        senderId: employee._id,
                        senderName: employee.employeeName,
                    })
                );
            } else {
                console.log("ws not running");
            }



            // Send OneSignal notification to HR
            const hrPlayerId = hr.playerId;  // Assuming `playerId` is stored for the HR user in your system
            
            console.log(` this is my player id ${hrPlayerId}`);

            if (hrPlayerId) {
                const message = `New leave request from ${employee.employeeName}`;
                const additionalData = {
                    type: 'leave_request',
                    leaveDetails,
                    senderId: employee._id,
                    senderName: employee.employeeName,
                };

                // Send the notification
                await sendNotification(message, hrPlayerId, additionalData);
            } else {
                console.log('HR does not have a valid playerId for OneSignal notification');
            }



            return res.status(200).send({ message: 'Leave request email sent successfully' });
        }




        return res.status(500).send({ error: 'Failed to create leave request' });
    } catch (error) {
        console.error('Error in leave_request:', error);
        return res.status(500).send({ error: 'Internal Server Error', details: error.message });
    }
};


module.exports.get_all_leaves = async (req, res) => {
    const { company_id, hr_id } = req.body; // Get the employee_id from the URL parameters

    try {
        // Query the LeaveStatus model to find all leave statuses for the employee
        const leaveStatuses = await LeaveStatus.find({
            company_id: company_id,
            receiver_hr_id: hr_id, // Find all leave statuses with the given employee ID
        });

        if (!leaveStatuses || leaveStatuses.length === 0) {
            return res.status(404).json({ message: 'No leaves Request' });
        }

        // Send the leave status data as the response
        return res.status(200).json(leaveStatuses);
    } catch (error) {
        console.error('Error fetching leave statuses:', error);
        res.status(500).json({ message: 'Error fetching leave statuses', error: error.message });
    }
};


module.exports.get_specific_employee_requests = async (req, res) => {
    const { employee_id, company_id } = req.body;

    try {
        // Await the query to get the actual data
        const leaveRequests = await LeaveStatus.find({
            company_id: company_id,
            sender_employee_id: employee_id,
        });

        // Check if no leave requests were found
        if (leaveRequests.length === 0) {
            return res.status(404).json({ message: 'No leave requests found' });
        }

        // Return the leave requests
        return res.status(200).json(leaveRequests);

    } catch (e) {
        console.error('Error:', e); // Log the error for debugging
        res.status(500).json({ message: 'Server error', error: e.message }); // Use `e.message` here
    }
};

module.exports.approve_or_reject_leave = async (req, res) => {
    const { leave_id, leave_status, hr_id } = req.body; // Get leave_id, leave_status (approved/rejected), and hr_id

    // Validate that the leave status is either 'approved' or 'rejected'
    if (!['approved', 'rejected'].includes(leave_status)) {
        return res.status(400).json({ message: 'Invalid leave status. It should be either "approved" or "rejected".' });
    }

    try {
        // Find the leave request by its ID and update the leave status
        const updatedLeave = await LeaveStatus.findOneAndUpdate(
            { _id: leave_id, receiver_hr_id: hr_id }, // Find by leave_id and hr_id
            { leave_status: leave_status }, // Update the leave status
            { new: true } // Return the updated document
        );

        if (!updatedLeave) {
            return res.status(404).json({ message: 'Leave request not found or HR does not have permission to update this leave.' });
        }

        // Find the employee's email using the leave_id or related employee ID
        const employee = await Employee.findById({ _id: updatedLeave.sender_employee_id });
        if (!employee) {
            return res.status(404).json({ message: 'Employee not found.' });
        }

        const employeeEmail = employee.email;

        const mailOptions = {
            from: process.env.EMAIL_USER,
            to: employeeEmail,
            subject: `Leave Request ${leave_status === 'approved' ? 'Approved' : 'Rejected'}`,
            text: `Dear ${employee.employeeName},\n\nYour leave request has been ${leave_status}.\n\nThank you,\nHR Team`
        };

        // Send the email
        await transporter.sendMail(mailOptions);

        await sendNotification({
            playerId: employee.playerId,
            title: 'Leave Approved',
            message: `Hi ${employee.name}, your leave request has been approved.`,
            subtitle: 'Tap to view details',
            data: {
                type: 'leave_approved'
            },
            // largeIcon: 'https://your-server.com/employee-photos/' + employee.photo // optional
        });

        // Send the updated leave request back as the response
        return res.status(200).json(updatedLeave);
    } catch (error) {
        console.error('Error updating leave status:', error);
        return res.status(500).json({ message: 'Error updating leave status', error: error.message });
    }
};

