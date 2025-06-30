const express = require("express");
const companyinventory = express.Router();
const profileController = require('../controller/user/image_upload');
const upload = require('../middleware/multer');


const Inventory = require("../controller/user/InventoryMangaement");



// Inventory
companyinventory.get('/api/getImageUrl', upload.single('image'), profileController.uploadInventoryImage);
companyinventory.post('/api/createInventory', Inventory.createInventoryItem);
companyinventory.delete('/api/deleteInventory/:id', Inventory.deleteInventoryItem);
companyinventory.get('/api/getAllInventory/:companyId', Inventory.getAllInventoryItems);
companyinventory.get('/api/getInventoryById/:id', Inventory.getInventoryItemById);
companyinventory.put('/api/updateInventoryItem/:id/:itemId', Inventory.updateInventoryItem);
companyinventory.post('/api/assignInventory/:id', Inventory.assignInventory);
companyinventory.post('/api/returnInventory/:id', Inventory.returnInventory);

companyinventory.put('/api/updateInventoryStatus/:id', Inventory.updateInventoryStatus);
companyinventory.get('/api/getInventoryItemLogs/:id', Inventory.getInventoryItemLogs);
companyinventory.get('/api/getInventoryAssignedToEmployee/:employeeId/:companyId', Inventory.getInventoryAssignedToEmployee);

module.exports = companyinventory;