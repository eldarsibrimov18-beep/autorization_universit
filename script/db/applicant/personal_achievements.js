const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("PersonalAchievement", {
        id_achievements: {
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
        name_achievements: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        score_achievements: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: 0
        },
        document_url: {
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
        tableName: 'personal_achievements'
    });
};