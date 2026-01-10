const Sequelize = require("sequelize")
const sequelize = new Sequelize("registration_oktagon", "root", "", {
    dialect: "mysql",
    host: "localhost",
    logging: false,
})

const Applicants = require("./applicant/applicant")(sequelize)
// const Applicants_certificate = require("./applicant/applicant_certificate")(sequelize)
// Applicants.belongsTo(Applicants_certificate)
module.exports = ({
    Applicants,
    // Applicants_certificate
})