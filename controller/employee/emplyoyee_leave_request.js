const nodemailer = require('nodemailer');
const Employee = require('../../models/employee');
const transporter = require("../../config/nodemailer");
const LeaveStatus = require("../../models/leave");
const Company = require("../../models/company")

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
        const { employeeId, leaveDetails } = req.body;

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
            sender_employee_id: employee._id,
            sender_employee_email: employee.email,
            company_id: company._id,
            company_email: company.email,
            receiver_hr_email: hr.email,
            receiver_hr_id: hr._id,
            leave_status: 'pending', // Default leave status
        });

        // Save the leave status and send an email
        const created = await leaveStatus.save();
        if (created) {
            await sendLeaveRequestEmail(employeeId, leaveDetails);
            return res.status(200).send({ message: 'Leave request email sent successfully' });
        }

        // If for some reason save fails without throwing an error
        return res.status(500).send({ error: 'Failed to create leave request' });
    } catch (error) {
        console.error('Error in leave_request:', error);
        return res.status(500).send({ error: 'Internal Server Error', details: error.message });
    }
};


module.exports.get_all_leaves = async (req, res) => {
    const { employee_id } = req.body; // Get the employee_id from the URL parameters
  
    try {
      // Query the LeaveStatus model to find all leave statuses for the employee
      const leaveStatuses = await LeaveStatus.find({
        sender_employee_id: employee_id, // Find all leave statuses with the given employee ID
      });
  
      if (!leaveStatuses || leaveStatuses.length === 0) {
        return res.status(404).json({ message: 'No leave statuses found for this employee' });
      }
  
      // Send the leave status data as the response
      res.status(200).json(leaveStatuses);
    } catch (error) {
      console.error('Error fetching leave statuses:', error);
      res.status(500).json({ message: 'Error fetching leave statuses', error: error.message });
    }
  };