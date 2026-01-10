const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("guardians", {
        id_guardian: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        relation_type: {
            type: DataTypes.ENUM('father','mother','guardian','other'),
            allowNull: false,
            defaultValue: 'guardian'
        },
        last_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        first_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        middle_name: {
            type: DataTypes.STRING,
            allowNull: true
        },
        passport_number: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        passport_series: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        passport_unit_code: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        passport_date_issues: {
            type: DataTypes.DATEONLY,
            allowNull: false
        },
        income_level: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        snils: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        residential_address: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        registration_address: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        phone: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        email: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'guardians'
    })
}