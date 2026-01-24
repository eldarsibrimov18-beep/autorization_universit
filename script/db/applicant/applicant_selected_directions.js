const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("ApplicantSelectedDirection", {
        id_selected_directions: {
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
        id_direction: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        priority: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: 1
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_selected_directions'
    });
};