const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicant_educations", {
        id_completed_educational: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        institution_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_educations'
    })
}