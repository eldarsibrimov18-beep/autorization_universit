const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Applicant", {
        id_application: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        login: {
            type: DataTypes.STRING(100),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        last_name: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        first_name: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        middle_name: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        passport_number: {
            type: DataTypes.INTEGER,
            allowNull: true,
            defaultValue: null
        },
        passport_series: {
            type: DataTypes.INTEGER,
            allowNull: true,
            defaultValue: null
        },
        passport_unit_code: {
            type: DataTypes.INTEGER,
            allowNull: true,
            defaultValue: null
        },
        passport_date_issues: {
            type: DataTypes.DATEONLY,
            allowNull: true,
            defaultValue: null
        },
        snils: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        type_of_certificate_diploma: {
            type: DataTypes.STRING(40),
            allowNull: true,
            defaultValue: null
        },
        the_need_for_a_dormitory: {
            type: DataTypes.STRING(40),
            allowNull: true,
            defaultValue: null
        },
        gender: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        residential_address: {
            type: DataTypes.STRING(200),
            allowNull: true,
            defaultValue: null
        },
        registration_address: {
            type: DataTypes.STRING(200),
            allowNull: true,
            defaultValue: null
        },
        phone: {
            type: DataTypes.STRING(50),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        email: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true,
                isEmail: true
            }
        },
        password_hash: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        source_of_information: {
            type: DataTypes.STRING(255),
            allowNull: true,
            defaultValue: null
        },
        token: {
            type: DataTypes.STRING(255),
            allowNull: true,
            defaultValue: null,
        }, token_created_at: {
            type: DataTypes.DATE,
            allowNull: true,
            defaultValue: null
        },
        is_verified: {
            type: DataTypes.BOOLEAN,
            allowNull: true,
            defaultValue: false
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicants'
    });
};