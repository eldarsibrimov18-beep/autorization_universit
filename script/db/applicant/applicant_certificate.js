const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicant_certificate", {
        id_certificate: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        item_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        score_of_subject: {
            type: DataTypes.DECIMAL(65,0),
            allowNull: false
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_certificate'
    })
}