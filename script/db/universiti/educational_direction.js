const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("EducationalDirection", {
        id_direction: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_skill: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        code: {
            type: DataTypes.STRING(20),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'educational_direction'
    });
};