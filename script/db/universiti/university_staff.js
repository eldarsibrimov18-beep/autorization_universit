const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("UniversityStaff", {
        id_staff: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_university: {
            type: DataTypes.BIGINT,
            allowNull: true,
            defaultValue: null
        },
        last_name: {
            type: DataTypes.STRING(100),
            allowNull: true,
            defaultValue: null
        },
        login: {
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
        phone: {
            type: DataTypes.STRING(20),
            allowNull: true,
            defaultValue: null
        },
        email: {
            type: DataTypes.STRING(100),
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
        tableName: 'university_staff'
    });
};