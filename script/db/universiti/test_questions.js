const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("TestQuestion", {
        id_question: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        name_subject: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        question_text: {
            type: DataTypes.TEXT,
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        right_answer: {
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
        tableName: 'test_questions'
    });
};