const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("ApplicantTestResult", {
        id_result: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_exam: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        total_number_of_points: {
            type: DataTypes.DECIMAL(65, 0),
            allowNull: false,
            defaultValue: null
        },
        recommended_direction_id: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_test_results'
    });
};