const express = require("express");
const ticking = express.Router();

const Ticket = require("../controller/user/tickingSystem");



ticking.post("/api/createTicket/:id", Ticket.createTicket);
ticking.get("/api/getTicketById/:id", Ticket.getTicketById);
ticking.put("/api/updateTicket/:ticketId/:employeeid", Ticket.updateTicket);
ticking.delete("/api/deleteTicket/:ticketId/:employeeId/:companyId", Ticket.deleteTicket);
ticking.put("/api/updateTicketStatus/:ticketId/:employeeid", Ticket.updateTicketStatus);
ticking.post("/api/repoenTicket/:ticketId/:employeeId", Ticket.reopenTicket);
ticking.get("/api/getTicketByEmployee/:employeeId", Ticket.getTicketsByEmployee);
ticking.get("/api/getAssignedTickets/:employeeId", Ticket.getAssignedTickets);
ticking.get("/api/getTicketsByStatus/:status/:companyId", Ticket.getTicketsByStatus);
ticking.get("/api/getTicketsByCategory/:category/:companyId", Ticket.getTicketsByCategory);

ticking.get("/api/getResolvedTickets/:employeeId/:companyId", Ticket.getResolvedTickets);
ticking.get("/api/getOpenTickets/:employeeId/:companyId", Ticket.getOpenTickets);
ticking.get("/api/getTicketsByCreatorAndCompany/:creatorId/:companyId", Ticket.getTicketsByCreatorAndCompany);
ticking.get("/api/getTicketsByCompany/:companyId", Ticket.getTicketsByCompany);




module.exports = ticking;