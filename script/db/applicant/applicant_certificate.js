const { DataTypes } = require("sequelize")
const ApplicantCertificate = sequelize.define('ApplicantCertificate', {
    id_certificate: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true,
        allowNull: false,
    },
    id_application: {
        type: DataTypes.INTEGER,
        allowNull: false,
    },
    item_name: {
        type: DataTypes.STRING(255),
        allowNull: true,
    },
    score_of_subject: {
        type: DataTypes.DECIMAL(65, 0),
        allowNull: true,
    },
}, {
    timestamps: false,
    underscored: true,
    tableName: 'applicant_certificate',
});