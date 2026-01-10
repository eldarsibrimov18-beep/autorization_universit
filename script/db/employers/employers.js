const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("employers", {
        id_employer: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        company_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        industry: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'employers'
    })
}