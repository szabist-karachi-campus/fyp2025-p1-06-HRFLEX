const CompanyData = require('../models/company_data');


module.exports.companyDataTest = async (req, res) => {

  try {
    // Get data from the request body
    const { company_id, company_info, locations } = req.body;

    // Create a new CompanyData document
    const newCompanyData = new CompanyData({
      company_id,
      company_info,
      locations,
    });

    // Save the new company data to the database
    const savedCompanyData = await newCompanyData.save();

    // Print the saved company data to the console
    console.log(savedCompanyData);

    // Send the saved company data as the response
    res.status(200).json(savedCompanyData);
  } catch (error) {
    console.error("Error saving company data:", error);
    res.status(500).json({ error: "Failed to save company data" });
  }
}


module.exports.test = async (req, res) => {
  res.status(200).json({ success: "working!" });
}
