const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicant_selected_directions", {
        id_selected_directions: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        id_direction: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        priority: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: 1
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_selected_directions'
    })
}