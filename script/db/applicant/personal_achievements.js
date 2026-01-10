const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("personal_achievements", {
        id_achievements: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        name_achievements: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        score_achievements: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: 0
        },
        document_url: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'personal_achievements'
    })
}