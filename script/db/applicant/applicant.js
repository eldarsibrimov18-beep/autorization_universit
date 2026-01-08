const { DataTypes } = require("sequelize");
module.exports = (sequelize) => {
    return sequelize.define("applicants", {
        id_application: {
            type: DataTypes.INTEGER,
            autoIncrement: true,
            primaryKey: true,
        },
        last_name: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, first_name: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, middle_name: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, passport_number: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }, passport_series: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }, passport_unit_code: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }, passport_date_issues: {
            type: DataTypes.DATE,
            allowNull: false,
            notEmpty: true
        }, snils: {
            type: DataTypes.INTEGER,
            allowNull: false,
            notEmpty: true
        }, type_of_certificate_diploma: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, the_need_for_a_dormitory: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, gender: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, residential_address: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, registration_address: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, phone: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, email: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, completed_educational_institution_one: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, completed_educational_institution_two: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, links_to_social_networks_1: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, links_to_social_networks_2: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }, source_of_information: {
            type: DataTypes.STRING,
            allowNull: false,
            notEmpty: true
        }
    }, {
        timestamps: false,
        underscored: true,
        tableName: 'applicants'
    })
}