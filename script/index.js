const express = require("express")
const app = express()
const dotenv = require("dotenv")
const path = require("path")
const bcrypt = require("bcryptjs")
const sequelize = require("sequelize")
const rateLimit = require('express-rate-limit');
const { body, validationResult } = require("express-validator")

const DB = () => {



    const db = require("./db/indexdb")
    const AdmissionOfTheApplicant = db.AdmissionOfTheApplicant
    const Applicant = db.Applicant
    const ApplicantCertificate = db.ApplicantCertificate
    const ApplicantEducation = db.ApplicantEducation
    const ApplicantSelectedDirection = db.ApplicantSelectedDirection
    const ApplicantTestResult = db.ApplicantTestResult
    const EducationalDirection = db.EducationalDirection
    const Employer = db.Employer
    const EmployerStaff = db.EmployerStaff
    const Exam = db.Exam
    const Guardian = db.Guardian
    const PersonalAchievement = db.PersonalAchievement
    const Skill = db.Skill
    const SocialLink = db.SocialLink
    const TestQuestion = db.TestQuestion
    const University = db.University
    const UniversityProgram = db.UniversityProgram
    const UniversityStaff = db.UniversityStaff
    const Vacancy = db.Vacancy

}
DB()

const registration = path.resolve("..", "registration.html")
const autotorization = path.resolve("..", "autotorization.html")
const style = path.resolve("..", "style")

const limit = rateLimit({
    windowMs: 60 * 1000,
    max: 2,
    message: 'Слишком много запросов, попробуйте позже'
})

app.use(express.static(style))
app.use(express.json())
dotenv.config({ quiet: true })

app.get("/registration", (req, res) => {
    res.sendFile(registration)
})

app.get("/autotorization", (req, res) => {
    res.sendFile(autotorization)
})

// ЭТО ДЛЯ ТЕСТОВ, ПОТОМ УДАЛИТЬ
app.get("", (req, res) => {
    res.sendFile(autotorization)
})


app.post("/registration", limit, [
    body("login")
        .trim()
        .isLength({ min: 2 })
        .withMessage("Логин должен быть не менее 2 символов"),

    body("email")
        .isEmail()
        .withMessage("Введите корректный email")
        .normalizeEmail(),

    body("номер телефона")
        .trim()
        .isMobilePhone('any') // Проверка на мобильный телефон (любой формат)
        .withMessage("Введите корректный номер телефона"),

    body('password')
        .isLength({ min: 8 })
        .withMessage('Пароль должен быть не менее 8 символов')
        .matches(/^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{ }|<>])/)
        .withMessage('Пароль должен содержать хотя бы одну заглавную букву, строчную букву, цифру и специальный символ'),

    body('repeat_password')
        .custom((value, { req }) => {
            if (value !== req.body.password) {
                throw new Error('Пароли не совпадают');
            }
            return true;
        })
], async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
        return res.status(400).json({ errors: errors.array() });
    }
    res.status(200).send("Успешная регистрация на сервере");
})
app.post("/autotorization", limit, async (req, res) => {
})


const HashPassword = async () => {
    try {
        const temporaryPassword = "fhiju2ytvgiuby8g7tiruyfvgiu7tf6rtcyvgu"
        const saltRound = 12
        const hashedPassword = await bcrypt.hash(temporaryPassword, saltRound)
        const isTruePassword = await bcrypt.compare("fhiju2ytvgiuby8g7ti;lkuruyfvgiu7tf6rtcyvgu", hashedPassword)
    } catch (error) {
        console.log("Ошибка при авторизации, подробнее - ", error)
    }
}
HashPassword()

app.listen(process.env.PORT || 3000, () => console.log("Подключение успешно"))