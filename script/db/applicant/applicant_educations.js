const { DataTypes } = require("sequelize")
const ApplicantEducation = sequelize.define('ApplicantEducation', {
    id_completed_educational: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true,
        allowNull: false,
    },
    id_application: {
        type: DataTypes.INTEGER,
        allowNull: false,
    },
    institution_name: {
        type: DataTypes.STRING(255),
        allowNull: false,
        validate: {
            notEmpty: true,
        },
    },
}, {
    timestamps: false,
    underscored: true,
    tableName: 'applicant_educations',
});