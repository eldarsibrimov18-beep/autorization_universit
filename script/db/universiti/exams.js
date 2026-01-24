const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Exam", {
        id_exam: {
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
        id_question: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        quantity_of_points: {
            type: DataTypes.DECIMAL(65, 0),
            allowNull: false,
            defaultValue: null
        },
        exam_date: {
            type: DataTypes.DATEONLY,
            allowNull: false,
            defaultValue: null
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'exams'
    });
};