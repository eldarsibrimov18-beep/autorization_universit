const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("ApplicantCertificate", {
        id_certificate: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            primaryKey: true
        },
        id_application: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        item_name: {
            type: DataTypes.STRING(255),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        score_of_subject: {
            type: DataTypes.DECIMAL(65, 0),
            allowNull: false,
            defaultValue: null
        },
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicant_certificate'
    });
};