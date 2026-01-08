const { Sequelize, DataTypes } = require('sequelize');

module.exports = (sequelize) => {
    // Model for `admission_of_the_applicant`
    const AdmissionOfTheApplicant = sequelize.define('AdmissionOfTheApplicant', {
        id_admission: {
            type: DataTypes.INTEGER,
            primaryKey: true,
            autoIncrement: true,
            allowNull: false,
        },
        id_application: {
            type: DataTypes.INTEGER,
            allowNull: false,
        },
        id_certificate: {
            type: DataTypes.INTEGER,
            allowNull: true,
        },
        id_result: {
            type: DataTypes.INTEGER,
            allowNull: true,
        },
        form_of_education: {
            type: DataTypes.STRING(255),
            allowNull: true,
        },
        basis_of_admission: {
            type: DataTypes.STRING(255),
            allowNull: true,
        },
        enrolled: {
            type: DataTypes.ENUM('Да', 'Нет'),
            allowNull: true,
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'admission_of_the_applicant',
    });
}