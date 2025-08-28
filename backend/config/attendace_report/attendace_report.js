const PDFDocument = require("pdfkit");
const fs = require("fs");
const moment = require("moment");
const path = require("path");
const mongoose = require("mongoose");
const axios = require("axios");
const sharp = require("sharp");

const Attendance_Record = require("../../models/attendaceRecord");
const Employee = require("../../models/employee");
const CompanyProfile = require("../../models/company_profile");

async function generateDailyAttendancePDF(companyId, date, res) {
  const start = new Date(date);
  const end = new Date(date);
  end.setDate(end.getDate() + 1);

  const records = await Attendance_Record.aggregate([
    {
      $match: {
        companyId: new mongoose.Types.ObjectId(companyId),
        date: { $gte: start, $lt: end },
      },
    },
    {
      $lookup: {
        from: "employees",
        localField: "employeeId",
        foreignField: "_id",
        as: "employee",
      },
    },
    { $unwind: "$employee" },
    {
      $project: {
        name: "$employee.employeeName",
        designation: "$employee.designation",
        status: 1,
        checkIn: 1,
        checkOut: 1,
        totalHoursWorked: 1,
      },
    },

  ]);

  // Get company data separately
  const company = await CompanyProfile.findOne({ company_id: companyId });

  const doc = new PDFDocument({ size: "A4", margin: 50 });
  res.setHeader("Content-Type", "application/pdf");
  const formattedDate = moment(date).format("YYYY-MM-DD");
  res.setHeader("Content-Disposition", `inline; filename=${formattedDate}_attendance_Record.pdf`);
  doc.pipe(res);

  if (company && company.company_image_url) {
    try {
      const imageRes = await axios.get(company.company_image_url, {
        responseType: "arraybuffer",
      });

      const imageBuffer = Buffer.from(imageRes.data, "binary");

      // Get image dimensions using sharp
      const metadata = await sharp(imageBuffer).metadata();
      const imageWidth = 100; // your fixed width
      const originalWidth = metadata.width;
      const originalHeight = metadata.height;

      const scalingFactor = imageWidth / originalWidth;
      const scaledHeight = originalHeight * scalingFactor;

      const pageWidth = doc.page.width;
      const x = (pageWidth - imageWidth) / 2;

      // Draw image
      doc.image(imageBuffer, x, 30, { width: imageWidth });

      // Push doc.y to after image height
      doc.y = 30 + scaledHeight + 20;

    } catch (error) {
      console.warn("Could not load or process company logo:", error.message);
    }
  }

  // Watermark
  const watermarkPath = path.join(__dirname, "logo_low.png");
  if (fs.existsSync(watermarkPath)) {
    const imageWidth = 300;
    const imageHeight = 300;
    const pageWidth = doc.page.width;
    const pageHeight = doc.page.height;
    const x = (pageWidth - imageWidth) / 2;
    const y = (pageHeight - imageHeight) / 2;

    doc.image(watermarkPath, x, y, {
      width: imageWidth,
      opacity: 0.05,
    });
  }

  // Title
  doc.fontSize(18).text("Daily Attendance Report", { align: "center" });
  doc.fontSize(12).text(`Date: ${moment(date).format("MMMM Do, YYYY")}`, { align: "center" });
  doc.moveDown(2);

  // Table layout
  const headers = ["Name", "Designation", "Status", "Check In", "Check Out", "Hours"];
  const columnWidths = [80, 90, 60, 80, 80, 80]; // Total: 470 (within 495 max usable)
  const totalWidth = columnWidths.reduce((a, b) => a + b);
  const startX = (doc.page.width - totalWidth) / 2;
  const startY = doc.y + 10;

  // Header row
  doc.font("Helvetica-Bold").fontSize(12);
  let x = startX;
  headers.forEach((header, i) => {
    doc.text(header, x, startY, {
      width: columnWidths[i],
      align: "center"
    });
    x += columnWidths[i];
  });

  // Line under header
  doc.moveTo(startX, startY + 20).lineTo(startX + totalWidth, startY + 20).stroke();
  doc.moveDown(2);
  doc.font("Helvetica");

  // Rows
  let currentY = startY + 30;
  records.forEach((r) => {
    const rowData = [
      r.name || "-",
      r.designation || "-",
      r.status || "-",
      r.checkIn ? moment(r.checkIn).format("hh:mm A") : "-",
      r.checkOut ? moment(r.checkOut).format("hh:mm A") : "-",
      r.totalHoursWorked ? r.totalHoursWorked.toString() : "-"
    ];

    const cellHeights = rowData.map((cell, i) =>
      doc.heightOfString(cell, { width: columnWidths[i], align: "left" })
    );
    const rowHeight = Math.max(...cellHeights) + 10;

    let x = startX;
    rowData.forEach((cell, i) => {
      doc.text(cell, x, currentY, {
        width: columnWidths[i],
        align: "center"
      });
      x += columnWidths[i];
    });

    currentY += rowHeight;
  });


  // --- Footer config ---
  const generatorName = "System Admin"; // You can make this dynamic if needed
  const timePart = moment().format("HHmmss").slice(1); // short 5-digit time string
  const pdfId = `${(company?.company_name || "Unknown").replace(/\s+/g, "")}${timePart}`;

  // Helper to draw footer
  function drawFooter() {
    const footerY = 750; // Safe static footer line
    const pageWidth = doc.page.width;
    doc.fontSize(10).fillColor("gray");

    doc.text(`Generated by: ${generatorName}`, 50, footerY, { align: "left" });
    doc.text(`PDF ID: ${pdfId}`, -50, footerY, { align: "right" }); // -50 means 50 from right
  }

  // Add footer on each new page
  doc.on("pageAdded", drawFooter);

  // Add footer on the first page
  drawFooter();

  doc.end();
}

module.exports = generateDailyAttendancePDF;
