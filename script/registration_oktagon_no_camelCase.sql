-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Янв 06 2026 г., 06:33
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `registration_oktagon`
--

-- --------------------------------------------------------

--
-- Структура таблицы `admission_of_the_applicant`
--

CREATE TABLE `admission_of_the_applicant` (
  `ID_admission` int(255) NOT NULL,
  `ID_application` int(255) DEFAULT NULL,
  `ID_certificate` int(255) DEFAULT NULL,
  `id_result` int(255) DEFAULT NULL,
  `Primary_selecte_direction` varchar(255) DEFAULT NULL,
  `Secondary_selected_direction` varchar(255) NOT NULL,
  `Tertiary_selected_direction` varchar(255) NOT NULL,
  `Form_of_education` varchar(255) DEFAULT NULL,
  `Basis_of_admission` varchar(255) DEFAULT NULL,
  `Enrolled` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant`
--

CREATE TABLE `applicant` (
  `ID_Application` int(255) NOT NULL,
  `Last_name` varchar(100) DEFAULT NULL,
  `First_name` varchar(100) DEFAULT NULL,
  `Middle_name` varchar(100) DEFAULT NULL,
  `Passport_number` int(10) DEFAULT NULL,
  `Passport_Series` int(10) DEFAULT NULL,
  `Passport_unit_code` int(10) DEFAULT NULL,
  `Passport_date_issues` date DEFAULT NULL,
  `Snils` int(100) DEFAULT NULL,
  `Type_of_certificate_diploma` varchar(40) DEFAULT NULL,
  `The_need_for_a_dormitory` varchar(40) DEFAULT NULL,
  `Gender` varchar(100) DEFAULT NULL,
  `Residential_address` varchar(200) DEFAULT NULL,
  `Registration_address` varchar(200) DEFAULT NULL,
  `Phone` varchar(50) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Completed_educational_institution_one` varchar(255) DEFAULT NULL,
  `Completed_educational_institution_two` varchar(255) NOT NULL,
  `Links_to_social_networks1` varchar(255) NOT NULL,
  `Links_to_social_networks2` varchar(255) NOT NULL,
  `Source_of_information` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicants_certificate`
--

CREATE TABLE `applicants_certificate` (
  `ID_certificate` int(11) NOT NULL,
  `ID_Application` int(255) DEFAULT NULL,
  `Type_of_certificate_diploma` int(11) DEFAULT NULL,
  `Item_name` int(11) DEFAULT NULL,
  `score_of_subject` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_test_result`
--

CREATE TABLE `applicant_test_result` (
  `id_result` int(11) NOT NULL,
  `id_application` int(255) NOT NULL,
  `recommended_direction_id` int(11) DEFAULT NULL,
  `test_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `competence`
--

CREATE TABLE `competence` (
  `id_competence` int(11) NOT NULL,
  `id_direction` int(11) NOT NULL,
  `name` varchar(255) NOT NULL COMMENT 'Название скилла, например разработчик чат ботов',
  `type` varchar(50) DEFAULT 'Hard Skills' COMMENT 'тип скилла Hard, Soft или Digital'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `educational_direction`
--

CREATE TABLE `educational_direction` (
  `id_direction` int(11) NOT NULL,
  `code` varchar(20) NOT NULL COMMENT 'Код направления, например 09.03.03',
  `name` varchar(255) NOT NULL COMMENT 'Название направления, например разработчики веб и мультимедия'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employer`
--

CREATE TABLE `employer` (
  `id_employer` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `industry` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employer_staff`
--

CREATE TABLE `employer_staff` (
  `id_staff` int(11) NOT NULL,
  `id_employer` int(11) NOT NULL,
  `first_Name` varchar(100) NOT NULL,
  `last_Name` varchar(100) NOT NULL,
  `middle_Name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `father_applicant`
--

CREATE TABLE `father_applicant` (
  `ID_father` int(255) NOT NULL,
  `ID_application` int(255) DEFAULT NULL,
  `Last_name` varchar(100) DEFAULT NULL,
  `First_name` varchar(100) DEFAULT NULL,
  `Middle_name` varchar(100) DEFAULT NULL,
  `Passport_number` int(10) DEFAULT NULL,
  `Passport_Series` int(10) DEFAULT NULL,
  `Passport_unit_code` int(10) DEFAULT NULL,
  `Passport_date_issues` date DEFAULT NULL,
  `Income_level` varchar(255) DEFAULT NULL,
  `Snils` int(100) DEFAULT NULL,
  `Residential_address` varchar(200) DEFAULT NULL,
  `Registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `Links_to_social_networks1` varchar(255) NOT NULL,
  `Links_to_social_networks2` varchar(255) NOT NULL,
  `Source_of_informati2on` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `mother_applicant`
--

CREATE TABLE `mother_applicant` (
  `ID_mother` int(255) NOT NULL,
  `ID_application` int(255) DEFAULT NULL,
  `Last_name` varchar(100) DEFAULT NULL,
  `First_name` varchar(100) DEFAULT NULL,
  `Middle_name` varchar(100) DEFAULT NULL,
  `Passport_number` int(10) DEFAULT NULL,
  `Passport_Series` int(10) DEFAULT NULL,
  `Passport_unit_code` int(10) DEFAULT NULL,
  `Passport_date_issues` date DEFAULT NULL,
  `Income_level` varchar(255) DEFAULT NULL,
  `Snils` int(100) DEFAULT NULL,
  `Residential_address` varchar(200) DEFAULT NULL,
  `Registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `Links_to_social_networks1` varchar(255) NOT NULL,
  `Links_to_social_networks2` varchar(255) NOT NULL,
  `Source_of_informati2on` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `personal_achievements`
--

CREATE TABLE `personal_achievements` (
  `ID_achievements` int(255) NOT NULL,
  `ID_application` int(255) DEFAULT NULL,
  `name_achievements` varchar(255) NOT NULL,
  `score_achievements` int(11) NOT NULL DEFAULT 0,
  `document_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `test_question`
--

CREATE TABLE `test_question` (
  `id_question` int(11) NOT NULL,
  `question_text` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university`
--

CREATE TABLE `university` (
  `id_university` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `short_name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university_program`
--

CREATE TABLE `university_program` (
  `id_program` int(11) NOT NULL,
  `id_university` int(11) NOT NULL,
  `id_direction` int(11) NOT NULL,
  `program_name` varchar(255) NOT NULL,
  `ege_score` int(3) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university_staff`
--

CREATE TABLE `university_staff` (
  `id_staff` int(11) NOT NULL,
  `id_university` int(11) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `Middle_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `vacancy`
--

CREATE TABLE `vacancy` (
  `id_vacancy` int(11) NOT NULL,
  `id_employer` int(11) NOT NULL,
  `id_direction` int(11) NOT NULL COMMENT 'Требуемое направление образования',
  `profession_name` varchar(255) NOT NULL,
  `salary` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `admission_of_the_applicant`
--
ALTER TABLE `admission_of_the_applicant`
  ADD PRIMARY KEY (`ID_admission`),
  ADD KEY `ID_application_index_admission` (`ID_application`);

--
-- Индексы таблицы `applicant`
--
ALTER TABLE `applicant`
  ADD PRIMARY KEY (`ID_Application`),
  ADD UNIQUE KEY `ID_application_index_snils` (`Snils`),
  ADD KEY `ID_application_index_Last_Name` (`Last_name`);

--
-- Индексы таблицы `applicants_certificate`
--
ALTER TABLE `applicants_certificate`
  ADD PRIMARY KEY (`ID_certificate`),
  ADD KEY `ID_application_index_certificate` (`ID_Application`);

--
-- Индексы таблицы `applicant_test_result`
--
ALTER TABLE `applicant_test_result`
  ADD PRIMARY KEY (`id_result`),
  ADD KEY `result_application` (`id_application`);

--
-- Индексы таблицы `competence`
--
ALTER TABLE `competence`
  ADD PRIMARY KEY (`id_competence`),
  ADD KEY `competence_direction` (`id_direction`);

--
-- Индексы таблицы `educational_direction`
--
ALTER TABLE `educational_direction`
  ADD PRIMARY KEY (`id_direction`),
  ADD KEY `direction_code` (`code`);

--
-- Индексы таблицы `employer`
--
ALTER TABLE `employer`
  ADD PRIMARY KEY (`id_employer`),
  ADD KEY `company_name` (`company_name`);

--
-- Индексы таблицы `employer_staff`
--
ALTER TABLE `employer_staff`
  ADD PRIMARY KEY (`id_staff`),
  ADD KEY `employer_staff_email` (`email`),
  ADD KEY `employer_staff_Last_Name` (`last_Name`),
  ADD KEY `employer_staff_emp` (`id_employer`);

--
-- Индексы таблицы `father_applicant`
--
ALTER TABLE `father_applicant`
  ADD PRIMARY KEY (`ID_father`),
  ADD KEY `ID_application_index_father` (`ID_application`);

--
-- Индексы таблицы `mother_applicant`
--
ALTER TABLE `mother_applicant`
  ADD PRIMARY KEY (`ID_mother`),
  ADD KEY `ID_application_index_mother` (`ID_application`);

--
-- Индексы таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  ADD PRIMARY KEY (`ID_achievements`),
  ADD KEY `idx_application` (`ID_application`);

--
-- Индексы таблицы `test_question`
--
ALTER TABLE `test_question`
  ADD PRIMARY KEY (`id_question`);

--
-- Индексы таблицы `university`
--
ALTER TABLE `university`
  ADD PRIMARY KEY (`id_university`),
  ADD KEY `university_full_name` (`full_name`),
  ADD KEY `university_short_name` (`short_name`);

--
-- Индексы таблицы `university_program`
--
ALTER TABLE `university_program`
  ADD PRIMARY KEY (`id_program`),
  ADD KEY `id_university_program` (`id_university`),
  ADD KEY `id_direction_program` (`id_direction`);

--
-- Индексы таблицы `university_staff`
--
ALTER TABLE `university_staff`
  ADD PRIMARY KEY (`id_staff`),
  ADD KEY `university_staff_last_name` (`last_name`),
  ADD KEY `id_university_staff` (`id_university`);

--
-- Индексы таблицы `vacancy`
--
ALTER TABLE `vacancy`
  ADD PRIMARY KEY (`id_vacancy`),
  ADD KEY `vacancy_employer` (`id_employer`),
  ADD KEY `vacancy_profession_name` (`profession_name`),
  ADD KEY `vacancyc_direction` (`id_direction`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `admission_of_the_applicant`
--
ALTER TABLE `admission_of_the_applicant`
  MODIFY `ID_admission` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicant`
--
ALTER TABLE `applicant`
  MODIFY `ID_Application` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicants_certificate`
--
ALTER TABLE `applicants_certificate`
  MODIFY `ID_certificate` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicant_test_result`
--
ALTER TABLE `applicant_test_result`
  MODIFY `id_result` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `competence`
--
ALTER TABLE `competence`
  MODIFY `id_competence` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `educational_direction`
--
ALTER TABLE `educational_direction`
  MODIFY `id_direction` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `employer`
--
ALTER TABLE `employer`
  MODIFY `id_employer` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `employer_staff`
--
ALTER TABLE `employer_staff`
  MODIFY `id_staff` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `father_applicant`
--
ALTER TABLE `father_applicant`
  MODIFY `ID_father` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `mother_applicant`
--
ALTER TABLE `mother_applicant`
  MODIFY `ID_mother` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  MODIFY `ID_achievements` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `test_question`
--
ALTER TABLE `test_question`
  MODIFY `id_question` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `university`
--
ALTER TABLE `university`
  MODIFY `id_university` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `university_program`
--
ALTER TABLE `university_program`
  MODIFY `id_program` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `university_staff`
--
ALTER TABLE `university_staff`
  MODIFY `id_staff` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `vacancy`
--
ALTER TABLE `vacancy`
  MODIFY `id_vacancy` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
