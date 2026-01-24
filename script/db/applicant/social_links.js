const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("SocialLink", {
        id_social_links: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null,
            autoIncrement: true,
            primaryKey: true
        },
        entity_id: {
            type: DataTypes.BIGINT,
            allowNull: false,
            defaultValue: null
        },
        entity_type: {
            type: DataTypes.ENUM('applicant', 'guardian'),
            allowNull: false,
            defaultValue: null,
            validate: {
                notEmpty: true
            }
        },
        link_url: {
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
        tableName: 'social_links'
    });
};