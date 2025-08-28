const Inventory = require("../../models/Inventory");
const Company = require("../../models/company");
const Employee = require("../../models/employee");
const CompanyProfile = require("../../models/company_profile");
const EmpProfile = require('../../models/profile');
const InventoryLog = require('../../models/inventorylog');
const mongoose = require("mongoose");
const { sendProfileNotification } = require("./notification");


// Create Inventory Item
module.exports.createInventoryItem = async (req, res) => {
    try {
        const { companyId, addedBy } = req.body;

        const company = await Company.findById(companyId);

        if (!company) {
            return res.status(400).json({ success: false, message: "Company does not exits" });
        }

        if (company._id != addedBy) {
            const added = await Employee.findById(addedBy);
            if (!added) {
                return res.status(400).json({ success: false, message: "added by user does not exits" });
            }
        }


        const newItem = new Inventory(req.body);

        if (!newItem) {
            return res.status(400).json({ success: false, message: "Incomplete data" });
        }

        await newItem.save();



        return res.status(200).json({ success: true, inventory: newItem });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Get All Inventory Items
module.exports.getAllInventoryItems = async (req, res) => {
    try {
        const companyId = req.params.companyId;

        const company = await Company.findById(companyId);

        if (!company) {
            return res.status(400).json({ success: false, message: "Company does not exits" });
        }

        const items = await Inventory.find({ companyId: companyId });

        return res.status(200).json({ success: true, data: items });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Get Single Inventory Item
module.exports.getInventoryItemById = async (req, res) => {
    try {
        const item = await Inventory.findById(req.params.id);
        if (!item) return res.status(404).json({ message: 'Item not found' });
        return res.status(200).json({ success: true, data: item });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Update Single Inventory Item
module.exports.updateInventoryItem = async (req, res) => {
    try {
        const { companyId } = req.body;
        const id = req.params.id;


        if (companyId !== id) {
            const employee = await Employee.findById(id);
            if (!employee) {
                return res.status(404).json({ success: false, message: "User not found" });
            }
            if (employee.role !== "admin") {
                return res.status(403).json({ success: false, message: "You are not authorized to update" });
            }
        }

        const item = await Inventory.findByIdAndUpdate(req.params.itemId, req.body, { new: true });

        if (!item) {
            return res.status(404).json({ success: false, message: 'Item not found' });
        }

        return res.status(200).json({ success: true, data: item });

    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Delete Inventory Item
module.exports.deleteInventoryItem = async (req, res) => {
    try {
        const item = await Inventory.findByIdAndDelete(req.params.id);
        if (!item) return res.status(404).json({ message: 'Item not found' });
        return res.status(200).json({ success: true, message: "Inventory deleted" });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

module.exports.assignInventory = async (req, res) => {
    try {
        const { employeeId, companyId } = req.body;

        const employee = await Employee.findById(employeeId);
        if (!employee)
            return res.status(400).json({ success: false, message: "Employee not found" });

        if (String(employee.company_id) !== companyId)
            return res.status(400).json({ success: false, message: "Company of employee does not match" });

        const item = await Inventory.findById(req.params.id);
        if (!item)
            return res.status(404).json({ message: 'Item not found' });

        if (item.status === "assigned")
            return res.status(400).json({ success: false, message: "Item already assigned" });

        const lastHistory = item.assignedHistory[item.assignedHistory.length - 1];
        if (lastHistory && !lastHistory.returnedAt) {
            return res.status(400).json({
                success: false,
                message: "Item is already assigned and not yet returned"
            });
        }

        item.status = 'assigned';
        item.assignedTo = employeeId;
        item.assignedHistory.push({
            employee: employeeId,
            assignedAt: new Date(),
            returnedAt: null
        });

        if (employee.playerId != null) {
            await sendProfileNotification([employee.playerId], "Inventory Assigned", `You have been assigned ${item.ItemName} by Admin`, employee.employeeName, `/view_inventory`, employee.role, null);
            // await sendProfileNotification(assignedPlayerIds, "New Ticket", `Ticket Raised by ${creator.employeeName}`, creator.employeeName, `/view_ticket`, category, null);

        }

        await item.save();

        await InventoryLog.create({
            inventoryId: item._id,
            action: 'assigned',
            performedBy: employeeId,
            note: `Assigned to ${employeeId}`
        });

        return res.status(200).json({ message: 'Item assigned', item });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


// Mark Inventory as Returned
module.exports.returnInventory = async (req, res) => {
    try {
        const { employeeId, companyId } = req.body;

        const employee = await Employee.findOne({ _id: employeeId, company_id: companyId });

        if (!employee) return res.status(400).json({ success: false, message: "employee not found" });

        const item = await Inventory.findById(req.params.id);
        if (!item) return res.status(404).json({ success: false, message: 'Item not found' });

        // Match latest assignment with the same employee and no returnedAt
        const lastAssignment = item.assignedHistory.find(
            entry =>
                entry.employee.toString() === employeeId &&
                entry.returnedAt === null
        );

        if (lastAssignment) {
            lastAssignment.returnedAt = new Date();
        } else {
            return res.status(400).json({ success: false, message: 'No active assignment found for this employee' });
        }

        item.status = 'available';
        item.assignedTo = null;
        await item.save();

        await InventoryLog.create({
            inventoryId: item._id,
            action: 'returned',
            performedBy: employeeId,
            note: `Returned by employee ${employeeId}`
        });

        return res.status(200).json({ message: 'Item returned and log updated', data: item });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Mark as Damaged, Lost, or Disposed
module.exports.updateInventoryStatus = async (req, res) => {
    try {
        const { status, reason, performedBy } = req.body;
        const item = await Inventory.findById(req.params.id);
        if (!item) return res.status(404).json({ message: 'Item not found' });

        // Check if the performedBy is the company itself
        if (item.companyId.toString() !== performedBy) {
            // If not company, check if employee and has admin role
            const employee = await Employee.findById(performedBy);
            if (!employee) {
                return res.status(400).json({ success: false, message: "User not found!" });
            }

            if (employee.role !== "admin") {
                return res.status(403).json({ success: false, message: "You are not authorized to change the status" });
            }
        }

        if (!["available", "assigned", "damaged", "disposed", "lost"].includes(status)) {
            return res.status(400).json({ message: 'Invalid status' });
        }

        // If changing from "assigned" to something else, set returnedAt
        if (item.status === "assigned" && status !== "assigned") {
            const lastAssignment = item.assignedHistory?.[item.assignedHistory.length - 1];

            if (lastAssignment && !lastAssignment.returnedAt) {
                lastAssignment.returnedAt = new Date(); // set return date
            }

            item.assignedTo = null; // unassign user
        }

        item.status = status;
        await item.save();

        await InventoryLog.create({
            inventoryId: item._id,
            action: status,
            performedBy,
            note: reason
        });

        return res.status(200).json({ message: `Item marked as ${status}`, data: item });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};


module.exports.getInventoryItemLogs = async (req, res) => {
    try {
        const inventoryId = req.params.id;

        // Validate inventoryId
        if (!inventoryId) {
            return res.status(400).json({
                success: false,
                message: "Invalid or missing inventory ID",
            });
        }

        // Fetch logs
        const logs = await InventoryLog.find({ inventoryId })
            .sort({ createdAt: -1 }) // optional: latest first
            .lean();

        // Handle no logs
        if (!logs || logs.length === 0) {
            return res.status(404).json({
                success: false,
                message: "No logs found for this inventory item",
            });
        }

        // Return logs
        return res.status(200).json({
            success: true,
            message: "Logs fetched successfully",
            logs,
        });

    } catch (error) {
        console.error(`[getInventoryItemLogs Error]: ${error.message}`);

        return res.status(500).json({
            success: false,
            message: "Server error while fetching inventory logs",
            error: error.message, // optionally remove in production
        });
    }
};


module.exports.getInventoryAssignedToEmployee = async (req, res) => {
    try {
        const { employeeId, companyId } = req.params;

        //  Validate ObjectIds
        if (!mongoose.Types.ObjectId.isValid(employeeId) || !mongoose.Types.ObjectId.isValid(companyId)) {
            return res.status(400).json({ success: false, message: "Invalid employee or company ID." });
        }

        const items = await Inventory.find({
            assignedTo: employeeId,
            companyId: companyId
        }).lean();

        if (!items || items.length === 0) {
            return res.status(404).json({ success: false, message: "No inventory assigned to this employee." });
        }

        return res.status(200).json({ success: true, message: "Inventory found.", data: items });

    } catch (error) {
        console.error(`[Get Inventory by Employee Error]: ${error.message}`);
        return res.status(500).json({ success: false, message: "Server error.", error: error.message });
    }
};
