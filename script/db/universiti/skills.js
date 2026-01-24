const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Skill", {
        id_skill: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        type: {
            type: DataTypes.STRING(50),
            allowNull: false,
            defaultValue: 'Hard Skills',
            validate: {
                notEmpty: true
            }
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'skills'
    });
};