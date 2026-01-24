const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("Vacancy", {
        id_vacancy: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_employer: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        id_direction: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        profession_name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        salary: {
            type: DataTypes.DECIMAL(10, 2),
            allowNull: false,
            defaultValue: null
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'vacancies'
    });
};