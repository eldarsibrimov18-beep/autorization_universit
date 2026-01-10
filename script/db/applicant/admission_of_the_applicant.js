const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("admission_of_the_applicant", {
        id_admission: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: true
        },
        id_certificate: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        id_result: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        form_of_education: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        basis_of_admission: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        },
        enrolled: {
            type: DataTypes.ENUM('Да', 'Нет'),
            allowNull: false,
            defaultValue: 'Нет'
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'admission_of_the_applicant'
    })
}