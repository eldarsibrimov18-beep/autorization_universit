const Sequelize = require("sequelize");
const sequelize = new Sequelize("registration_oktagon", "root", "", {
    dialect: "mysql",
    host: "localhost",
    logging: false,
});

const AdmissionOfTheApplicant = require("./applicant/admission_of_the_applicant")(sequelize);
const Applicant = require("./applicant/applicant")(sequelize);
const ApplicantCertificate = require("./applicant/applicant_certificate")(sequelize);
const ApplicantEducation = require("./applicant/applicant_educations")(sequelize);
const ApplicantSelectedDirection = require("./applicant/applicant_selected_directions")(sequelize);
const ApplicantTestResult = require("./applicant/applicant_test_results")(sequelize);
const EducationalDirection = require("./universiti/educational_direction")(sequelize);
const Employer = require("./employers/employers")(sequelize);
const EmployerStaff = require("./employers/employer_staff")(sequelize);
const Exam = require("./universiti/exams")(sequelize);
const Guardian = require("./applicant/guardians")(sequelize);
const PersonalAchievement = require("./applicant/personal_achievements")(sequelize);
const Skill = require("./universiti/skills")(sequelize);
const SocialLink = require("./applicant/social_links")(sequelize);
const TestQuestion = require("./universiti/test_questions")(sequelize);
const University = require("./universiti/universities")(sequelize);
const UniversityProgram = require("./universiti/university_program")(sequelize);
const UniversityStaff = require("./universiti/university_staff")(sequelize);
const Vacancy = require("./employers/vacancies")(sequelize);

AdmissionOfTheApplicant.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(AdmissionOfTheApplicant, { foreignKey: 'id_application' });
ApplicantCertificate.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantCertificate, { foreignKey: 'id_application' });
ApplicantEducation.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantEducation, { foreignKey: 'id_application' });
ApplicantSelectedDirection.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantSelectedDirection, { foreignKey: 'id_application' });
ApplicantTestResult.belongsTo(EducationalDirection, { foreignKey: 'recommended_direction_id', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(ApplicantTestResult, { foreignKey: 'recommended_direction_id' });
EducationalDirection.belongsTo(Skill, { foreignKey: 'id_skill', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Skill.hasMany(EducationalDirection, { foreignKey: 'id_skill' });
EmployerStaff.belongsTo(Employer, { foreignKey: 'id_employer', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Employer.hasMany(EmployerStaff, { foreignKey: 'id_employer' });
Exam.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(Exam, { foreignKey: 'id_application' });
Guardian.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(Guardian, { foreignKey: 'id_application' });
PersonalAchievement.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(PersonalAchievement, { foreignKey: 'id_application' });
UniversityProgram.belongsTo(EducationalDirection, { foreignKey: 'id_direction', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(UniversityProgram, { foreignKey: 'id_direction' });
UniversityStaff.belongsTo(University, { foreignKey: 'id_university', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
University.hasMany(UniversityStaff, { foreignKey: 'id_university' });
Vacancy.belongsTo(Employer, { foreignKey: 'id_employer', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Employer.hasMany(Vacancy, { foreignKey: 'id_employer' });


module.exports = {
    AdmissionOfTheApplicant, Applicant, ApplicantCertificate, ApplicantEducation, ApplicantSelectedDirection, ApplicantTestResult, EducationalDirection, Employer, EmployerStaff, Exam, Guardian, PersonalAchievement, Skill, SocialLink, TestQuestion, University, UniversityProgram, UniversityStaff, Vacancy,
    sequelize
};