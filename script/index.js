// БИБЛИОТЕКИ
const express = require("express")
const app = express()
const dotenv = require("dotenv").config()
const path = require("path")
const bcrypt = require("bcryptjs")
const sequelize = require("sequelize")
const rateLimit = require('express-rate-limit');
const { body, validationResult, header } = require("express-validator")
const crypto = require("crypto");
const nodemailer = require("nodemailer");
const JWT = require("jsonwebtoken")
const cookieParser = require("cookie-parser")


// ИМПОРТ ИЗ БД
const db = require("./db/indexdb")
const { Op } = require("sequelize");
const applicant = require("./db/applicant/applicant")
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
// СТАТИСТИЧЕСКИЕ ДАННЫЕ
const registration = path.resolve("..", "registration.html")
const autotorization = path.resolve("..", "autotorization.html")
const pendingPage = path.resolve("..", "pending.html")
const siteOktagon = path.resolve("..", "site_oktagon.html")
const style = path.resolve("..", "style")
const newPasswordHtmlDocument = path.resolve("..", "new_password.html")

app.use(express.static(style))
//  НАСТРОЙКА ПАРСИНГА ДАННЫХ С ФОРМЫ В ФОРМАТЕ JSON
app.use(express.json());
app.use(cookieParser())
app.use(express.urlencoded({ extended: true }));
// МАКСИМАЛЬНОЕ КОЛЛИЧЕСВО ЗАПРОСОВ В МИНУТ
const limit = rateLimit({
    windowMs: 60 * 1000,
    max: 10, // Чуть увеличил для тестов
    message: 'Слишком много запросов, попробуйте позже'
})
// НАСТРОЙКА ПОЧТОВИКА ДЛЯ GMAIL)
const transporter = nodemailer.createTransport({
    host: "smtp.gmail.com",
    port: 587,
    secure: false, // true для 465, false для других портов
    auth: {
        user: process.env.email_google_application,
        pass: process.env.password_google_application
    },
    tls: {
        rejectUnauthorized: false // Помогает, если есть проблемы с сертификатами на Windows
    }
});

// === НОВОЕ РЕГУЛЯРНОЕ ВЫРАЖЕНИЕ ДЛЯ ПАРОЛЯ ===
// Мин. 8 символов, 1 цифра, 1 заглавная буква, 1 спецсимвол (или нижнее подчеркивание)
const passwordRegex = /^(?=.*\d)(?=.*[A-Z])(?=.*[\W_]).{8,}$/;
const passwordErrorMsg = "Пароль слишком простой (мин. 8 символов, 1 цифра, 1 заглавная буква, 1 спецсимвол)";

// ВАЛИДАЦИЯ ДЛЯ РЕГИСТРАЦИИ
const registerValidation = [
    body("login").isLength({ min: 2 }).withMessage("Логин слишком короткий"),
    body("email").isEmail().withMessage("Некорректная почта"),
    body("password")
        .matches(passwordRegex)
        .withMessage(passwordErrorMsg), // Сервер выдаст эту ошибку, если условий нет
    body("phone").notEmpty().withMessage("Номер телефона обязателен")
];

// Валидация при сбросе пароля
const resetPassword = [
    body("newPassword")
        .matches(passwordRegex)
        .withMessage(passwordErrorMsg)
];
const loginValidation = [
    body("email").isEmail().withMessage("Некорректная почта"),
    body("password").notEmpty().withMessage("Введите пароль")
];



// МАРШРУТЫ

app.get("/registration", (req, res) => {
    res.sendFile(registration)
})
app.get("/autotorization", (req, res) => {
    res.sendFile(autotorization)
})

app.get("/pending", (req, res) => {
    res.sendFile(pendingPage)
})

app.get("/site_oktagon", (req, res) => {
    try {
        const token = req.cookies.token
        if (!token) {
            res.sendFile(autotorization)
            return
        }
        const decoded = JWT.verify(token, process.env.secret_JWT_key)
        res.sendFile(siteOktagon)
    } catch (err) {
        res.status(400).json({ mess: "Произошла ошибка сервера, повторите вход через некроторое вермя" })
    }

})
app.get("/", (req, res) => {
    if (req.query.verified === 'true') {
        res.redirect("/site_oktagon");
    } else {
        res.sendFile(registration)
    }
})

app.post("/registration", limit, registerValidation, async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
        // Возвращаем первую ошибку, чтобы показать её пользователю
        return res.status(400).json({
            message: errors.array()[0].msg,
            errors: errors.array()
        });
    }
    const { login, email, phone, password, role } = req.body;
    try {
        const hashedPassword = await bcrypt.hash(password, 12);
        const verificationToken = crypto.randomBytes(32).toString("hex");
        let user;

        const loginInDataBase =
            await Applicant.findOne({ where: { login } }) ||
            await EmployerStaff.findOne({ where: { login } }) ||
            await UniversityStaff.findOne({ where: { login } })
        const emailInDataBase =
            await Applicant.findOne({ where: { email } }) ||
            await EmployerStaff.findOne({ where: { email } }) ||
            await UniversityStaff.findOne({ where: { email } })

        if (loginInDataBase || emailInDataBase) {
            res.status(405).json({ message: "Пользователь с таким логином или почтной уже есть в системе" })
            return
        }
        if (role === "applicant") {
            user = await Applicant.create({
                login,
                email,
                phone,
                password_hash: hashedPassword,
                token: verificationToken,
                is_verified: false,
                token_created_at: new Date()
            });
        } else if (role === "employer_staff") {
            user = await EmployerStaff.create({
                login,
                email,
                phone,
                password_hash: hashedPassword,
                token: verificationToken,
                is_verified: false,
                token_created_at: new Date()
            });
        } else if (role === "universiti_staff") {
            user = await UniversityStaff.create({
                login,
                email,
                phone,
                password_hash: hashedPassword,
                token: verificationToken,
                is_verified: false,
                token_created_at: new Date()
            });
        } else {
            return res.status(400).send("Неверная роль");
        }
        const mailOptions = {
            from: process.env.email_google_application,
            to: email,
            subject: "Подтверждение регистрации",
            html: `
            <div style="font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; background-color: #f4f7f9; padding: 50px 20px; text-align: center;">
        <div style="max-width: 600px; margin: 0 auto; background-color: #ffffff; border-radius: 12px; padding: 40px; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
            
            <h1 style="color: #1a1a1a; font-size: 28px; margin-bottom: 20px; font-weight: 700;">
                Добро пожаловать в OKTAGON!
            </h1>
            
            <p style="color: #666666; font-size: 16px; line-height: 1.6; margin-bottom: 30px;">
                Мы рады, что вы присоединились к нашей платформе. Чтобы начать работу и получить доступ ко всем функциям, пожалуйста, подтвердите ваш адрес электронной почты.
            </p>

            <div style="margin-top: 40px;">
                <a href="${process.env.baseUrl}/verify-email?token=${verificationToken}" 
                   style="background-color: #0062FF; color: #ffffff; padding: 16px 32px; text-decoration: none; border-radius: 8px; font-weight: 600; font-size: 16px; display: inline-block; transition: background-color 0.3s ease;">
                    Подтвердить почту
                </a>
            </div>

            <hr style="border: none; border-top: 1px solid #eeeeee; margin: 40px 0 20px 0;">
            <p style="color: #999999; font-size: 13px; line-height: 1.4;">
                Если вы не регистрировались на нашем сайте, просто проигнорируйте это письмо.<br>
                Ссылка действительна в течение 10 минут.
            </p>
        </div>
        
        <p style="color: #b0b0b0; font-size: 12px; margin-top: 20px;">
            © 2026 OKTAGON Platform. Все права защищены.
        </p>
    </div>
            `
        };
        await transporter.sendMail(mailOptions)
            .then(() => console.log("Письмо успешно отправлено на", email))
            .catch((err) => console.error("ОШИБКА NODEMAILER:", err.message));

        res.json({ message: "Регистрация успешна! Проверьте почту." });
    } catch (error) {
        console.error("ОБЩАЯ ОШИБКА:", error);
        res.status(500).json({ error: "Ошибка при регистрации" });
    }
});
app.get("/verify-email", async (req, res) => {
    const { token } = req.query;
    if (!token) return res.send("Неверная ссылка.");
    try {
        // Мы не знаем, какой тип пользователя кликнул, ищем во всех 3 таблицах
        let user = await Applicant.findOne({ where: { token } });
        let type = 'applicant';
        if (!user) {
            user = await EmployerStaff.findOne({ where: { token } });
            type = 'employer';
        }
        if (!user) {
            user = await UniversityStaff.findOne({ where: { token } });
            type = 'university';
        }
        if (!user) {
            return res.send("Токен не найден или устарел.");
        }
        const tokenTime = new Date(user.updatedAt).getTime();
        const currentTime = new Date().getTime();
        const tenMinutes = 10 * 60 * 1000;

        if ((currentTime - tokenTime) > tenMinutes) {
            return res.status(400).send("Срок действия ссылки истек (более 10 минут). Пройдите регистрацию заново.");
        }

        user.is_verified = true;
        user.token = null;
        await user.save();

        res.redirect("/site_oktagon");
    } catch (error) {
        console.error(error);
        res.send("Ошибка подтверждения.");
    }
});
app.post("/autotorization", async (req, res) => {
    const { login, password, email } = req.body; // login здесь может быть и почтой, если вы так настроили
    let role = null
    try {
        // 1. Ищем пользователя в таблицах по логину или почте
        let user = await Applicant.findOne({
            where: { [Op.or]: [{ login: login }, { email: login }] }
        });
        role = "applicant"
        if (!user) {
            user = await EmployerStaff.findOne({
                where: { [Op.or]: [{ login: login }, { email: login }] }
            });
            role = "employerStaff"
        }
        if (!user) {
            user = await UniversityStaff.findOne({
                where: { [Op.or]: [{ login: login }, { email: login }] }
            });
            role = "universityStaff"
        }

        // 2. Если пользователь не найден
        if (!user) {
            return res.status(401).json({ error: "Неверные данные" });
        }

        // 3. Проверяем пароль (используя bcrypt)
        const isMatch = await bcrypt.compare(password, user.password_hash);
        if (!isMatch) {
            return res.status(401).json({ error: "Неверные данные" });
        }

        // 4. Проверяем, подтверждена ли почта (опционально, но логично)
        if (!user.is_verified) {
            return res.status(403).json({ error: "Почта не подтверждена" });
        }
        const playold = {
            login: user.login,
            role,
        }
        const token = JWT.sign(
            playold, process.env.secret_JWT_key, { expiresIn: "1h" }
        )
        // Если всё успешно
        res.cookie('token', token, {
            httpOnly: true,    // Защита от XSS (JS не увидит куку)
            secure: false,      // когда стоит true вход может осуществится только с https, пока посталю на false, ибо для тестов так будет легче
            sameSite: 'strict', // Защита от CSRF-атак
        });
        res.status(200).json({ message: "Успешный вход" });

    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Ошибка сервера" });
    }
});



app.post("/forgot-password", async (req, res) => {
    const { email } = req.body;
    if (!email) return res.status(400).json({ error: "Введите email" });

    try {
        // Ищем пользователя во всех таблицах
        let user = await Applicant.findOne({ where: { email } });
        let type = 'applicant';

        if (!user) {
            user = await EmployerStaff.findOne({ where: { email } });
            type = 'employer';
        }
        if (!user) {
            user = await UniversityStaff.findOne({ where: { email } });
            type = 'university';
        }

        if (!user) {
            return res.status(404).json({ error: "Пользователь с такой почтой не найден" });
        }

        const resetToken = crypto.randomBytes(32).toString("hex");

        user.token = resetToken;
        user.token_created_at = new Date();
        await user.save();

        const resetLink = `${process.env.baseUrl}/reset-password-page?token=${resetToken}`;

        await transporter.sendMail({
            from: process.env.email_google_application,
            to: email,
            subject: "Восстановление пароля OKTAGON",
            html: `
               <div style="font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; background-color: #f4f7f9; padding: 50px 20px; text-align: center;">
        <div style="max-width: 600px; margin: 0 auto; background-color: #ffffff; border-radius: 12px; padding: 40px; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
            
            <h1 style="color: #1a1a1a; font-size: 28px; margin-bottom: 20px; font-weight: 700;">
                Cбросить пароль на платформе Oktagon
            </h1>
            
            <p style="color: #666666; font-size: 16px; line-height: 1.6; margin-bottom: 30px;">
               Нам жаль, что вы потеряли свой пароль, перейдя по этой ссылке вас перебросит на страницу сброса пароля
            </p>

            <div style="margin-top: 40px;">
                <a href="${resetLink}"
                   style="background-color: #0062FF; color: #ffffff; padding: 16px 32px; text-decoration: none; border-radius: 8px; font-weight: 600; font-size: 16px; display: inline-block; transition: background-color 0.3s ease;">
                    Подтвердить почту
                </a>
            </div>

            <hr style="border: none; border-top: 1px solid #eeeeee; margin: 40px 0 20px 0;">
            <p style="color: #999999; font-size: 13px; line-height: 1.4;">
                Если вы не сбрасывали пароль на нашем сайте, просто проигнорируйте это письмо.<br>
            </p>
        </div>
        
        <p style="color: #b0b0b0; font-size: 12px; margin-top: 20px;">
            © 2026 OKTAGON Platform. Все права защищены.
        </p>
    </div>
            `
        });

        res.status(200).json({ message: "Инструкция успешно отправлена на почту" });

    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Ошибка сервера при отправке письма" });
    }
});

// 2. Страница ввода нового пароля
app.get("/reset-password-page", (req, res) => {
    const token = req.query.token;
    if (!token) return res.send("Ошибка: Нет токена");
    res.sendFile(newPasswordHtmlDocument);
});

// 3. Логика сохранения нового пароля
app.post("/reset-password", resetPassword, async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
        // Возврат ошибки валидации пароля
        return res.status(400).json({
            message: errors.array()[0].msg,
            errors: errors.array()
        });
    }

    const { token, newPassword } = req.body;

    try {
        // Поиск пользователя
        let user = await Applicant.findOne({ where: { token } });
        if (!user) user = await EmployerStaff.findOne({ where: { token } });
        if (!user) user = await UniversityStaff.findOne({ where: { token } });

        if (!user || !user.token || user.token === "") {
            return res.status(400).send("Ссылка недействительна или уже использована.");
        }

        // Проверка времени по вашей новой колонке token_created_at
        const tokenCreationTime = new Date(user.token_created_at).getTime();
        const now = Date.now();

        if (!tokenCreationTime || (now - tokenCreationTime) > 10 * 60 * 1000) {
            return res.status(400).send("Срок действия ссылки истек (10 минут).");
        }

        // Хеширование и сохранение
        const hashedPassword = await bcrypt.hash(newPassword, 12);
        user.password_hash = hashedPassword;
        user.token = "";
        user.token_created_at = null;
        await user.save();

        res.status(200).send("Пароль успешно обновлен");

    } catch (error) {
        console.error("Ошибка при смене пароля:", error);
        res.status(500).send("Ошибка сервера");
    }
});
// ХЕШИРУЕМ ПАРОЛЬ
const HashPassword = async (password) => {
    try {
        const saltRound = 12
        const hashedPassword = await bcrypt.hash(password, saltRound)
        const isTruePassword = await bcrypt.compare("fhiju2ytvgiuby8g7ti;lkuruyfvgiu7tf6rtcyvgu", hashedPassword)
    } catch (error) {
        console.log("Ошибка при авторизации, подробнее - ", error)
    }
}
app.listen(process.env.PORT || 3000, () => console.log("Подключение успешно"))