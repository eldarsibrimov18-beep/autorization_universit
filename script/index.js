const express = require("express")
const app = express()
const dotenv = require("dotenv")
const path = require("path")
const bcrypt = require("bcryptjs")
const sequelize = require("sequelize")




const db = require("./db/indexdb")
const Applicants = db.Applicants
const Applicants_certificate = db.Applicants_certificate



const registration = path.resolve("..", "registration.html")
const autotorization = path.resolve("..", "autotorization.html")
const style = path.resolve("..", "style")


app.use(express.static(style))
dotenv.config({ quiet: true })

app.get("/registration", (req, res) => {
    res.sendFile(registration)
})

app.get("/autotorization", (req, res) => {
    res.sendFile(autotorization)
})


// app.post("/registration", async (req, res) => {
//     console.log(res.body)
// })
// app.post("/autotorization", async (req, res) => {
//     await console.log(res.body)
// })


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