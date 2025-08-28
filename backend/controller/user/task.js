const mongoose = require("mongoose");
const Task = require("../../models/task");
const Company = require("../../models/company");
const Employee = require("../../models/employee");
const EmployeeProfile = require("../../models/profile");
const CompanyProfile = require("../../models/company_profile");
const Profile = require("../../models/profile");
const { sendProfileNotification } = require("./notification");

module.exports.add_task = async (req, res) => {
    const { companyId, createdById, createdByType, assignedEmpsId, projectName, taskTitle, taskDescription, priority } = req.body;
    try {
        // check if any value is empty
        if (
            !companyId || !createdById || !projectName || !taskTitle ||
            !taskDescription || !priority || !Array.isArray(assignedEmpsId) || assignedEmpsId.length === 0
        ) {
            return res.status(400).json({ error: "Values are incomplete" });
        }

        let taskCreator;
        let creatorName;
        let creatorProfileImg;

        // check the creator of task is from company schema or employee Schema
        if (createdByType === "emp") {
            taskCreator = await Employee.findById(createdById);
            creatorName = taskCreator.employeeName;
            const creatorProfile = await EmployeeProfile.findOne({ 'overview.employee_id': createdById });
            creatorProfileImg = creatorProfile.profile.profile_image;
        } else if (createdByType === "comp") {
            taskCreator = await Company.findById(createdById);
            creatorName = taskCreator.Companyname;
            const creatorProfile = await CompanyProfile.findOne({ 'company_id': createdById });
            creatorProfileImg = creatorProfile.company_image_url;
        }

        // check the creator of task exist in database;
        if (!taskCreator && !creatorName) {
            return res.status(404).json({ error: "User Not Found" });
        }

        const employees = await Employee.find(
            { _id: { $in: assignedEmpsId } },
            { playerId: 1, _id: 0 } // only return playerId
        );

        const playerIds = employees.map(emp => emp.playerId);

        const subString = playerIds.length > 1 ? `and ${playerIds.length} others` : '';

        // 3. Create task
        const task = new Task({
            companyId,
            createdById,
            assignedEmployeesId: assignedEmpsId,
            isCompleted: false,
            projectName,
            taskAlltitle: [taskTitle],
            taskAllDescription: [taskDescription],
            taskAllDateEdited: [new Date()],
            priority: priority

        });



        await sendProfileNotification(playerIds, "New Task Assigned", `Task Assigned to you${subString} by ${creatorName}`, creatorProfileImg, creatorName,"/all_task");

        await task.save();

        return res.status(200).json({ success: 'task created and assigned and notification send' });

    } catch (e) {
        return res.status(500).json({ "error": e });
    }


}

module.exports.edit_task = async (req, res) => {
    try {
        const { id } = req.params;
        const {
            assignedEmployeesId,
            projectName,
            taskTitle,
            taskDescription,
            priority,
            progressPercentage
        } = req.body;

        // Find the task by ID
        const task = await Task.findById(id);
        if (!task) {
            return res.status(404).json({ error: 'Task not found' });
        }

        // Update fields if they are provided in the request body
        if (assignedEmployeesId) task.assignedEmployeesId = assignedEmployeesId;
        if (projectName) task.projectName = projectName;
        if (taskTitle) task.taskAlltitle.push(taskTitle);
        if (taskDescription) task.taskAllDescription.push(taskDescription);
        if (priority) task.priority = priority;
        if (progressPercentage !== undefined) task.progressPercentage = progressPercentage;

        // Update edit history
        task.taskAllDateEdited.push(new Date());
        task.totalEdits += 1;


        // Save the updated task
        await task.save();

        res.status(200).json({ message: 'Task updated successfully'});
    } catch (error) {
        console.error('Error updating task:', error);
        res.status(500).json({ error: 'An error occurred while updating the task' });
    }
}

module.exports.delete_task = async (req, res) => {
    try {
        const { id } = req.params;

        if (!id) {
            return res.status(400).json({ unsuccessful: 'id not found' });
        }

        const task = await Task.findById(id);

        if (!task) {
            return res.status(404).json({ unsuccessful: 'task not found' });
        }

        const isdeleted = await task.deleteOne();

        if (!isdeleted) {
            return res.status(500).json({ successful: 'Error while deleting ' });
        }

        return res.status(200).json({ successful: 'task deleted successfully' });

    } catch (e) {
        return res.status(500).json({ error: e });
    }
}

module.exports.getAllTasks = async (req, res) => {
    try {
        const { id } = req.params;

        if (!id) {
            return res.status(400).json({ success: false, message: 'Company ID is missing' });
        }

        // Step 1: Fetch all tasks
        const tasks = await Task.find({ companyId: id });

        // Step 2: Get all unique assigned employee IDs from all tasks
        const allAssignedEmpIds = tasks.flatMap(task => task.assignedEmployeesId);
        const uniqueEmpIds = [...new Set(allAssignedEmpIds)];

        // Step 3: Fetch profiles where overview.employee_id matches
        const profiles = await Profile.find({
            'overview.employee_id': { $in: uniqueEmpIds }
        }).select('overview.employee_id overview.name profile.profile_image');

        // Step 4: Create a map of employee_id => profile
        const profileMap = {};
        profiles.forEach(profile => {
            profileMap[profile.overview.employee_id] = profile;
        });

        // Step 5: Attach profile data to each task
        const enrichedTasks = tasks.map(task => {
            const assignedProfiles = task.assignedEmployeesId.map(empId => profileMap[empId]);
            return {
                ...task.toObject(),
                assignedProfiles: assignedProfiles.filter(p => p) // Remove nulls
            };
        });

        // Return enriched tasks
        return res.status(200).json({
            success: true,
            message: 'All Company Tasks with profile images',
            data: enrichedTasks
        });
    } catch (error) {
        console.error('Error fetching tasks:', error);
        return res.status(500).json({ success: false, message: 'Internal server error' });
    }
};

module.exports.getEmployeeTasks = async (req, res) => {
    try {
        const { id, compId } = req.params; // Employee ID

        if (!id || !mongoose.Types.ObjectId.isValid(id) || !compId || !mongoose.Types.ObjectId.isValid(compId)) {
            return res.status(400).json({ success: false, message: 'Valid IDs is required' });
        }

        // Find tasks where the employee is assigned
        const tasks = await Task.find({ assignedEmployeesId: id, companyId: compId });

        // Step 2: Get all unique assigned employee IDs from all tasks
        const allAssignedEmpIds = tasks.flatMap(task => task.assignedEmployeesId);
        const uniqueEmpIds = [...new Set(allAssignedEmpIds)];

        // Step 3: Fetch profiles where overview.employee_id matches
        const profiles = await Profile.find({
            'overview.employee_id': { $in: uniqueEmpIds }
        }).select('overview.employee_id overview.name profile.profile_image');

        // Step 4: Create a map of employee_id => profile
        const profileMap = {};
        profiles.forEach(profile => {
            profileMap[profile.overview.employee_id] = profile;
        });

        // Step 5: Attach profile data to each task
        const enrichedTasks = tasks.map(task => {
            const assignedProfiles = task.assignedEmployeesId.map(empId => profileMap[empId]);
            return {
                ...task.toObject(),
                assignedProfiles: assignedProfiles.filter(p => p) // Remove nulls
            };
        });

        // Return enriched tasks
        return res.status(200).json({
            success: true,
            message: 'All Company Tasks with profile images',
            data: enrichedTasks
        });
    } catch (error) {
        console.error('Error fetching employee tasks:', error);
        return res.status(500).json({ success: false, message: 'Internal server error' });
    }
};
