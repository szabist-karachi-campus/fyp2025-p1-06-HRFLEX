const Ticket = require("../../models/ticket");
const Employee = require("../../models/employee");
const Company = require("../../models/company");

// tested
module.exports.createTicket = async (req, res) => {
    try {

        const { title, description, category, priority, assignedTo, companyId } = req.body;

        const creator = await Employee.findById(req.params.id);
        if (!creator) return res.status(400).json({ success: false, message: "Ticket creator not found" });


        const company = await Company.findById(companyId);
        if (!company) return res.status(400).json({ success: false, message: "Company not found" });


        const assignee = await Employee.findOne({ _id: assignedTo, company_id: companyId });
        if (!assignee) return res.status(400).json({ success: false, message: "Assigned employee not found in the company" });


        if (assignee.department.toLowerCase() !== category.toLowerCase()) {
            return res.status(400).json({
                success: false,
                message: `Assigned employee must be from ${category} department`,
            });
        }

        const newTicket = new Ticket({
            title,
            description,
            category,
            priority,
            createdBy: creator._id,
            assignedTo,
            companyId,
        });

        await newTicket.save();

        return res.status(200).json({
            success: true,
            message: "Ticket created successfully",
            ticket: newTicket,
        });

    } catch (err) {
        console.error("Error creating ticket:", err.message);
        return res.status(500).json({ success: false, message: err.message });
    }
};

//tested
module.exports.getTicketById = async (req, res) => {
    try {
        const ticket = await Ticket.findById(req.params.id);
        if (!ticket) return res.status(404).json({ message: 'Ticket not found' });
        return res.status(200).json({ success: true, ticket });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.updateTicket = async (req, res) => {
    try {

        const { ticketId, employeeid } = req.params;
        const ticket = await Ticket.findById(ticketId);
        if (!ticket) {
            return res.status(404).json({ message: 'Ticket not found' });
        }



        const isCreator = ticket.createdBy.toString() === employeeid;
        const isAssignee = ticket.assignedTo && ticket.assignedTo.toString() === employeeid;

        if (!isCreator && !isAssignee) {
            return res.status(403).json({ message: "You are not authorized to update this ticket" });
        }

        const updatedTicket = await Ticket.findByIdAndUpdate(
            ticketId,
            req.body,
            { new: true }
        );

        return res.status(200).json({ success: true, ticket: updatedTicket });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


module.exports.deleteTicket = async (req, res) => {
    try {
        const { employeeId, companyId, ticketId } = req.params;

        // Validate employee
        const employee = await Employee.findOne({ _id: employeeId, company_id: companyId });
        if (!employee) return res.status(400).json({ success: false, message: "Employee not found" });

        // Fetch the ticket
        const ticket = await Ticket.findById(ticketId);
        if (!ticket) return res.status(404).json({ message: 'Ticket not found' });

        // Check permission
        const isCreator = ticket.createdBy.toString() === employeeId;
        const isAssigned = ticket.assignedTo && ticket.assignedTo.toString() === employeeId;
        const isResolved = ticket.status === "resolved";

        if (!isCreator && !(isAssigned && isResolved)) {
            return res.status(403).json({
                success: false,
                message: 'You are not authorized to delete this ticket',
            });
        }

        await Ticket.findByIdAndDelete(ticketId);
        return res.status(200).json({ success: true, message: 'Ticket deleted successfully' });

    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


// tested
module.exports.updateTicketStatus = async (req, res) => {
    try {
        const { ticketId, employeeid } = req.params;
        const { status } = req.body;
        const ticket = await Ticket.findById(ticketId);
        if (!ticket) return res.status(404).json({ message: 'Ticket not found' });

        const isCreator = ticket.createdBy.toString() === employeeid;
        const isAssignee = ticket.assignedTo && ticket.assignedTo.toString() === employeeid;

        if (!isCreator && !isAssignee) {
            return res.status(403).json({ message: "You are not authorized to update this ticket" });
        }

        ticket.status = status;
        if (status === 'resolved') ticket.resolvedAt = new Date();
        await ticket.save();
        return res.status(200).json({ success: true, ticket });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.reopenTicket = async (req, res) => {
    try {
        const ticket = await Ticket.findById(req.params.ticektId);
        if (!ticket) return res.status(404).json({ message: 'Ticket not found' });

        if (req.params.employeeId != ticket.createdBy) {
            return res.status(403).json({ message: "you are authorized to reopen the ticket" });
        }
        ticket.status = 'open';
        ticket.reopened = true;
        ticket.resolvedAt = null;
        await ticket.save();
        return res.status(200).json({ success: true, ticket });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getTicketsByEmployee = async (req, res) => {
    try {
        const employee = await Employee.findById(req.params.employeeId);
        if (!employee) return res.status(400).json({ success: false, message: "employee not found" });

        const tickets = await Ticket.find({ createdBy: req.params.employeeId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getAssignedTickets = async (req, res) => {
    try {
        const employee = await Employee.findById(req.params.employeeId);
        if (!employee) return res.status(400).json({ success: false, message: "employee not found" });

        const tickets = await Ticket.find({ assignedTo: req.params.employeeId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getTicketsByStatus = async (req, res) => {
    try {
        const { status, companyId } = req.params;

        const allowedStatuses = ["open", "in_progress", "resolved", "closed"];
        if (!allowedStatuses.includes(status)) {
            return res.status(400).json({
                success: false,
                message: `Invalid status. Allowed values are: ${allowedStatuses.join(", ")}`
            });
        }

        const tickets = await Ticket.find({ status: status, companyId: companyId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


// tested
module.exports.getTicketsByCategory = async (req, res) => {
    try {
        const { category, companyId } = req.params;
        const tickets = await Ticket.find({ category: category, companyId: companyId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getResolvedTickets = async (req, res) => {
    try {
        const employee = await Employee.findOne({ _id: req.params.employeeId, company_id: req.params.companyId });
        if (!employee) return res.status(400).json({ success: false, message: "employee not found" })

        const tickets = await Ticket.find({ status: 'resolved', companyId: req.params.companyId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getOpenTickets = async (req, res) => {
    try {
        const employee = await Employee.findOne({ _id: req.params.employeeId, company_id: req.params.companyId });
        if (!employee) return res.status(400).json({ success: false, message: "employee not found" })
        const tickets = await Ticket.find({ status: 'open', companyId: req.params.companyId });
        return res.status(200).json({ success: true, tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

