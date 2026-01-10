const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicants", {
        id_application: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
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
        snils: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        type_of_certificate_diploma: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        the_need_for_a_dormitory: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        gender: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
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
        },
        source_of_information: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicants'
    })
}