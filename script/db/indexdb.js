const Sequelize = require("sequelize");
const sequelize = new Sequelize("registration_oktagon", "root", "", {
    dialect: "mysql",
    host: "localhost",
    logging: false,
});

// Import all models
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

// Set up associations based on foreign keys

// admission_of_the_applicant associations
AdmissionOfTheApplicant.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
AdmissionOfTheApplicant.belongsTo(ApplicantCertificate, { foreignKey: 'id_certificate', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
AdmissionOfTheApplicant.belongsTo(ApplicantTestResult, { foreignKey: 'id_result', onDelete: 'CASCADE', onUpdate: 'CASCADE' });

// applicant_certificate associations
ApplicantCertificate.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantCertificate, { foreignKey: 'id_application' });

// applicant_educations associations
ApplicantEducation.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantEducation, { foreignKey: 'id_application' });

// applicant_selected_directions associations
ApplicantSelectedDirection.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(ApplicantSelectedDirection, { foreignKey: 'id_application' });
ApplicantSelectedDirection.belongsTo(EducationalDirection, { foreignKey: 'id_direction', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(ApplicantSelectedDirection, { foreignKey: 'id_direction' });

// applicant_test_results associations
ApplicantTestResult.belongsTo(Exam, { foreignKey: 'id_exam', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Exam.hasMany(ApplicantTestResult, { foreignKey: 'id_exam' });
ApplicantTestResult.belongsTo(EducationalDirection, { foreignKey: 'recommended_direction_id', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(ApplicantTestResult, { foreignKey: 'recommended_direction_id' });

// educational_direction associations
EducationalDirection.belongsTo(Skill, { foreignKey: 'id_skill', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Skill.hasMany(EducationalDirection, { foreignKey: 'id_skill' });

// employer_staff associations
EmployerStaff.belongsTo(Employer, { foreignKey: 'id_employer', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Employer.hasMany(EmployerStaff, { foreignKey: 'id_employer' });

// exams associations
Exam.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(Exam, { foreignKey: 'id_application' });
Exam.belongsTo(TestQuestion, { foreignKey: 'id_question', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
TestQuestion.hasMany(Exam, { foreignKey: 'id_question' });

// guardians associations
Guardian.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(Guardian, { foreignKey: 'id_application' });

// personal_achievements associations
PersonalAchievement.belongsTo(Applicant, { foreignKey: 'id_application', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Applicant.hasMany(PersonalAchievement, { foreignKey: 'id_application' });

// university_program associations
UniversityProgram.belongsTo(University, { foreignKey: 'id_university', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
University.hasMany(UniversityProgram, { foreignKey: 'id_university' });
UniversityProgram.belongsTo(EducationalDirection, { foreignKey: 'id_direction', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(UniversityProgram, { foreignKey: 'id_direction' });

// university_staff associations
UniversityStaff.belongsTo(University, { foreignKey: 'id_university', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
University.hasMany(UniversityStaff, { foreignKey: 'id_university' });

// vacancies associations
Vacancy.belongsTo(Employer, { foreignKey: 'id_employer', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
Employer.hasMany(Vacancy, { foreignKey: 'id_employer' });
Vacancy.belongsTo(EducationalDirection, { foreignKey: 'id_direction', onDelete: 'CASCADE', onUpdate: 'CASCADE' });
EducationalDirection.hasMany(Vacancy, { foreignKey: 'id_direction' });

// For social_links, no explicit FK, handled by triggers, so no association defined here

module.exports = {
    AdmissionOfTheApplicant,
    Applicant,
    ApplicantCertificate,
    ApplicantEducation,
    ApplicantSelectedDirection,
    ApplicantTestResult,
    EducationalDirection,
    Employer,
    EmployerStaff,
    Exam,
    Guardian,
    PersonalAchievement,
    Skill,
    SocialLink,
    TestQuestion,
    University,
    UniversityProgram,
    UniversityStaff,
    Vacancy,
    sequelize  // Add this line to export sequelize
};