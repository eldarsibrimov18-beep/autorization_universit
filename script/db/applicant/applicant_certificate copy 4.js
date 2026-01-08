const { DataTypes } = require("sequelize")
module.exports = (sequelize) => {
    return sequelize.define("applicant_certificate", {
        id_certificate: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }, type_of_certificate_diploma: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, item_name: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, score_of_subject: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_certificate'
    })
}