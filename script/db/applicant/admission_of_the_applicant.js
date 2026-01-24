const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("AdmissionOfTheApplicant", {
        id_admission: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        id_application: {
            type: DataTypes.BIGINT,
            allowNull: true,
            defaultValue: null
        },
        id_certificate: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        id_result: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        form_of_education: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        basis_of_admission: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        enrolled: {
            type: DataTypes.ENUM('Да', 'Нет'),
            allowNull: false,
            defaultValue: 'Нет',
            validate: {
                notEmpty: true
            }
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'admission_of_the_applicant'
    });
};