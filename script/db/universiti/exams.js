const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("exams", {
        id_exam: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        id_question: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        quantity_of_points: {
            type: DataTypes.DECIMAL(65,0),
            allowNull: false
        },
        exam_date: {
            type: DataTypes.DATEONLY,
            allowNull: false
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'exams'
    })
}