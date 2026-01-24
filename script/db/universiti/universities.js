const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("University", {
        id_university: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        full_name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        short_name: {
            type: DataTypes.STRING(100),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        description: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: 'Наш университет...',
            validate: {
                notEmpty: true
            }
        },
        website: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: 'https://yandex.ru',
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
        tableName: 'universities'
    });
};