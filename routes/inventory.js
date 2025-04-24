const express = require("express");
const companyinventory = express.Router();


const Inventory = require("../controller/user/InventoryMangaement");



// Inventory
companyinventory.post('/api/createInventory', Inventory.createInventoryItem);
companyinventory.delete('/api/deleteInventory/:id', Inventory.deleteInventoryItem);
companyinventory.get('/api/getAllInventory', Inventory.getAllInventoryItems);
companyinventory.get('/api/getInventoryById/:id', Inventory.getInventoryItemById);
companyinventory.put('/api/updateInventory/:id', Inventory.updateInventoryItem);
companyinventory.post('/api/assignInventory/:id', Inventory.assignInventory);
companyinventory.post('/api/returnInventory/:id', Inventory.returnInventory);
companyinventory.put('/api/updateInventoryStatus/:id', Inventory.updateInventoryStatus);

module.exports = companyinventory;