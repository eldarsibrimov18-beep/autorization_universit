const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicant_test_results", {
        id_result: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_exam: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        total_number_of_points: {
            type: DataTypes.DECIMAL(65, 0),
            allowNull: false
        },
        recommended_direction_id: {
            type: DataTypes.INTEGER,
            allowNull: false
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_test_results'
    })
}