const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("social_links", {
        id_social_links: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        entity_id: {
            type: DataTypes.INTEGER,
            allowNull: false
        },
        entity_type: {
            type: DataTypes.ENUM('applicant','guardian'),
            allowNull: false
        },
        link_url: {
            type: DataTypes.STRING,
            allowNull: false,
            validate: {
                notEmpty: true
            }
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'social_links'
    })
}