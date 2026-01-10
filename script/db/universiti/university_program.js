const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("university_program", {
        id_program: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_university: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        id_direction: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        program_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        ege_score: {
            type: DataTypes.INTEGER,
            allowNull: false,
            defaultValue: 0
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'university_program'
    })
}