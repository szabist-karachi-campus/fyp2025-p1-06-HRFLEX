const Ticket = require("../../models/ticket");
const Employee = require("../../models/employee");
const Company = require("../../models/company");
const { sendProfileNotification } = require("./notification");
// tested
module.exports.createTicket = async (req, res) => {
    try {
        const { title, description, category, priority, companyId } = req.body;

        // 1. Find the creator
        const creator = await Employee.findById(req.params.id);
        if (!creator) {
            return res.status(400).json({ success: false, message: "Ticket creator not found" });
        }

        // 2. Verify company exists
        const company = await Company.findById(companyId);
        if (!company) {
            return res.status(400).json({ success: false, message: "Company not found" });
        }

        // 3. Find all employees in the company with matching role/department
        const matchedEmployees = await Employee.find({
            company_id: companyId,
            $or: [
                { role: { $regex: new RegExp(category, 'i') } },
                { department: { $regex: new RegExp(category, 'i') } },
            ]
        });

        if (!matchedEmployees.length) {
            return res.status(400).json({
                success: false,
                message: `No employees with category '${category}' found in the company`,
            });
        }
        const assignedPlayerIds = matchedEmployees
            .map(emp => emp.playerId)
            .filter(playerId => playerId);

        if (assignedPlayerIds.length > 0) {
            await sendProfileNotification(assignedPlayerIds, "New Ticket", `Ticket Raised by ${creator.employeeName}`, creator.employeeName, `/view_ticket`, category, null);

        }



        // 4. Create ticket with all matched employees as assignedTo
        const newTicket = new Ticket({
            title,
            description,
            category,
            priority,
            createdBy: creator._id,
            assignedTo: matchedEmployees.map(emp => emp._id), // list of ObjectIds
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
        return res.status(500).json({
            success: false,
            message: "Server Error: " + err.message,
        });
    }
};

//tested
module.exports.getTicketById = async (req, res) => {
    try {
        const ticket = await Ticket.findById(req.params.id);
        if (!ticket) return res.status(404).json({ message: 'Ticket not found' });
        return res.status(200).json({ success: true, ticket: ticket });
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
        const isAssignee = ticket.assignedTo?.includes(employeeid);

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
        if (!ticket) return res.status(404).json({ success: false, message: 'Ticket not found' });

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


        const updater = await Employee.findById(employeeid);

        // Check if updater is creator
        if (updater._id.toString() === ticket.createdBy.toString()) {
            // Notify all assignees except updater
            const otherAssignees = ticket.assignedTo.filter(id => id.toString() !== updater._id.toString());
            const recipients = await Employee.find({ _id: { $in: otherAssignees }, playerId: { $ne: null } });

            const playerIds = recipients.map(emp => emp.playerId);

            if (playerIds.length > 0) {
                await sendProfileNotification(
                    playerIds,
                    "Ticket Updated",
                    `Ticket of ${updater.employeeName}, updated to ${ticket.status}`,
                    updater.employeeName,
                    `/view_ticket`,
                    "ticket",
                    null
                );
            }
        }

        // Check if updater is one of the assignees
        else if (ticket.assignedTo.some(id => id.toString() === updater._id.toString())) {
            // Notify creator if not the updater
            if (ticket.createdBy.toString() !== updater._id.toString()) {
                const creator = await Employee.findById(ticket.createdBy);
                if (creator?.playerId) {
                    await sendProfileNotification(
                        [creator.playerId],
                        "Ticket Updated",
                        `Ticket of ${updater.employeeName}, updated to ${ticket.status}`,
                        updater.employeeName,
                        `/view_ticket`,
                        "ticket",
                        null
                    );
                }
            }
        }

        return res.status(200).json({ success: true, ticket: ticket });
    } catch (err) {
        console.log(err.message) ;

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
        return res.status(200).json({ success: true, ticket: ticket });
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
        return res.status(200).json({ success: true, tickets: tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// tested
module.exports.getAssignedTickets = async (req, res) => {
    try {
        const employeeId = req.params.employeeId;

        // Check if the employee exists
        const employee = await Employee.findById(employeeId);
        if (!employee) {
            return res.status(400).json({ success: false, message: "Employee not found" });
        }

        // Find all tickets where assignedTo contains the employeeId
        const tickets = await Ticket.find({ assignedTo: { $in: [employeeId] } });

        return res.status(200).json({ success: true, tickets: tickets });
    } catch (err) {
        console.error("Error in getAssignedTickets:", err.message);
        return res.status(500).json({ success: false, message: err.message });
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
        return res.status(200).json({ success: true, tickets: tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


// tested
module.exports.getTicketsByCategory = async (req, res) => {
    try {
        const { category, companyId } = req.params;
        const company = await Company.findById(companyId);
        if (!company) return res.status(400).json({ success: false, message: "Company not found" });

        const tickets = await Ticket.find({ category: category, companyId: companyId });
        return res.status(200).json({ success: true, tickets: tickets });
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
        return res.status(200).json({ success: true, ticekts: tickets });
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
        return res.status(200).json({ success: true, tickets: tickets });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


module.exports.getTicketsByCreatorAndCompany = async (req, res) => {
    try {
        const { creatorId, companyId } = req.params;

        // Validate creator
        const creator = await Employee.findById(creatorId);
        if (!creator) {
            return res.status(404).json({
                success: false,
                message: "Ticket creator not found",
            });
        }

        // Find tickets by creator and company
        const tickets = await Ticket.find({
            createdBy: creatorId,
            companyId: companyId,
        });

        return res.status(200).json({
            success: true,
            tickets: tickets,
        });
    } catch (err) {
        console.error("Error fetching tickets:", err.message);
        return res.status(500).json({
            success: false,
            message: "Internal Server Error",
        });
    }
};


module.exports.getTicketsByCompany = async (req, res) => {
    try {
        const { companyId } = req.params;

        if (!companyId) {
            return res.status(400).json({ success: false, message: 'Invalid company ID' });
        }

        // Get all tickets that belong to this company
        const tickets = await Ticket.find({ companyId }).lean(); // lean() for performance

        return res.status(200).json({
            success: true,
            total: tickets.length,
            tickets,
        });
    } catch (err) {
        console.error('[getTicketsByCompany] Error:', err);
        return res.status(500).json({
            success: false,
            message: 'Server error while fetching company tickets',
        });
    }
};

