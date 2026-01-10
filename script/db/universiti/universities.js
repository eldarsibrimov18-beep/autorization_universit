const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("universities", {
        id_university: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        full_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        short_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        description: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            },
            defaultValue: 'Наш университет...'
        },
        website: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            },
            defaultValue: 'https://yandex.ru'
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'universities'
    })
}