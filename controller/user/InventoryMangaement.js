const Inventory = require("../../models/Inventory");
const Company = require("../../models/company");
const Employee = require("../../models/employee");
const CompanyProfile = require("../../models/company_profile");
const EmpProfile = require('../../models/profile');
const InventoryLog = require('../../models/inventorylog');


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
        return res.status(200).json({ success: true, newItem });
    } catch (err) {
        return res.status(500).json({ message: err.message });
    }
};

// Get All Inventory Items
module.exports.getAllInventoryItems = async (req, res) => {
    try {
        const { companyId } = req.body;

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
        const item = await Inventory.findByIdAndUpdate(req.params.id, req.body, { new: true });
        if (!item) return res.status(404).json({ message: 'Item not found' });
        return res.status(200).json({ success: true, data: item });
    } catch (err) {
        res.status(500).json({ message: err.message });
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

// Assign Inventory to Employee
module.exports.assignInventory = async (req, res) => {
    try {
        const { employeeId, companyId } = req.body;

        const employee = await Employee.findById(employeeId);
        if (!employee) return res.status(400).json({ success: false, message: "employee not found" });
        if (employee.company_id != companyId) return res.status(400).json({ success: false, message: "company of employee not found" });

        const item = await Inventory.findById(req.params.id);
        if (!item) return res.status(404).json({ message: 'Item not found' });

        item.status = 'assigned';
        item.assignedTo = employeeId;
        item.assignedHistory.push({
            employee: employeeId,
            assignedAt: new Date(),
            returnedAt: null
        });

        await item.save();

        console.log(item._id);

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
        if (!item) return res.status(404).json({ message: 'Item not found' });

        // Match latest assignment with the same employee and no returnedAt
        const lastAssignment = item.assignedHistory.find(
            entry =>
                entry.employee.toString() === employeeId &&
                entry.returnedAt === null
        );

        if (lastAssignment) {
            lastAssignment.returnedAt = new Date();
        } else {
            return res.status(400).json({ message: 'No active assignment found for this employee' });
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

        return res.status(200).json({ message: 'Item returned and log updated', item });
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
        

        if (!["available", "assigned", "damaged", "disposed", 'lost'].includes(status)) {
            return res.status(400).json({ message: 'Invalid status' });
        }

        item.status = status;
        await item.save();

        await InventoryLog.create({
            inventoryId: item._id,
            action: status,
            performedBy: performedBy,
            note: reason
        });

        res.json({ message: `Item marked as ${status}`, item });
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
};
