const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("UniversityProgram", {
        id_program: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_university: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        id_direction: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        program_name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        ege_score: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: 0
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'university_program'
    });
};