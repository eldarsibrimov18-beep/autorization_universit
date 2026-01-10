const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("vacancies", {
        id_vacancy: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_employer: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        id_direction: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        profession_name: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        salary: {
            type: DataTypes.DECIMAL(10, 2),
            allowNull: false
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'vacancies'
    })
}