const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Guardian", {
        id_guardian: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_application: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        relation_type: {
            type: DataTypes.ENUM('father', 'mother', 'guardian', 'other'),
            allowNull: false,
            defaultValue: 'guardian',
            validate: {
                notEmpty: true
            }
        },
        last_name: {
            type: DataTypes.STRING(100),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        first_name: {
            type: DataTypes.STRING(100),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        middle_name: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        passport_number: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: null
        },
        passport_series: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: null
        },
        passport_unit_code: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: null
        },
        passport_date_issues: {
            type: DataTypes.DATEONLY,
            allowNull: false,
            defaultValue: null
        },
        income_level: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        snils: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        residential_address: {
            type: DataTypes.STRING(200),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        registration_address: {
            type: DataTypes.STRING(200),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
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
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'guardians'
    });
};