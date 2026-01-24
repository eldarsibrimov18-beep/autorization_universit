const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("ApplicantEducation", {
        id_completed_educational: {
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
        institution_name: {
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
        tableName: 'applicant_educations'
    });
};