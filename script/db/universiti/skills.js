const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("skills", {
        id_skill: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        type: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            },
            defaultValue: 'Hard Skills'
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'skills'
    })
}