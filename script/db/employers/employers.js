const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Employer", {
        id_employer: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        company_name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        industry: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        phone: {
            type: DataTypes.STRING(20),
            allowNull: true,
            defaultValue: null
        },
        email: {
            type: DataTypes.STRING(255),
            allowNull: true,
            defaultValue: null,
            validate: {
                isEmail: true
            }
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'employers'
    });
};