-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Янв 07 2026 г., 04:03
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
  `id_admission` int(255) NOT NULL,
  `id_application` int(255) DEFAULT NULL,
  `id_certificate` int(255) DEFAULT NULL,
  `id_result` int(255) DEFAULT NULL,
  `primary_selected_direction` varchar(255) DEFAULT NULL,
  `secondary_selected_direction` varchar(255) NOT NULL,
  `tertiary_selected_direction` varchar(255) NOT NULL,
  `form_of_education` varchar(255) DEFAULT NULL,
  `basis_of_admission` varchar(255) DEFAULT NULL,
  `enrolled` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicants`
--

CREATE TABLE `applicants` (
  `id_application` int(255) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `passport_number` int(10) DEFAULT NULL,
  `passport_series` int(10) DEFAULT NULL,
  `passport_unit_code` int(10) DEFAULT NULL,
  `passport_date_issues` date DEFAULT NULL,
  `snils` int(100) DEFAULT NULL,
  `type_of_certificate_diploma` varchar(40) DEFAULT NULL,
  `the_need_for_a_dormitory` varchar(40) DEFAULT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `residential_address` varchar(200) DEFAULT NULL,
  `registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `completed_educational_institution_one` varchar(255) DEFAULT NULL,
  `completed_educational_institution_two` varchar(255) NOT NULL,
  `links_to_social_networks_1` varchar(255) NOT NULL,
  `links_to_social_networks_2` varchar(255) NOT NULL,
  `source_of_information` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `applicants`
--

INSERT INTO `applicants` (`id_application`, `last_name`, `first_name`, `middle_name`, `passport_number`, `passport_series`, `passport_unit_code`, `passport_date_issues`, `snils`, `type_of_certificate_diploma`, `the_need_for_a_dormitory`, `gender`, `residential_address`, `registration_address`, `phone`, `email`, `completed_educational_institution_one`, `completed_educational_institution_two`, `links_to_social_networks_1`, `links_to_social_networks_2`, `source_of_information`) VALUES
(1, 'Иванов', 'Иван', 'Иванович', 123456, 4500, 770001, '2015-05-20', 123456789, 'Аттестат', 'Да', 'Мужской', 'г. Москва, ул. Ленина, д. 1', 'г. Москва, ул. Ленина, д. 1', '+79001234567', 'ivanov@example.com', 'Школа №1', 'Нет', 'vk.com/ivanov', 't.me/ivanov', 'Интернет');

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_certificate`
--

CREATE TABLE `applicant_certificate` (
  `id_certificate` int(11) NOT NULL,
  `id_application` int(255) DEFAULT NULL,
  `type_of_certificate_diploma` varchar(255) DEFAULT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `score_of_subject` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `applicant_certificate`
--

INSERT INTO `applicant_certificate` (`id_certificate`, `id_application`, `type_of_certificate_diploma`, `item_name`, `score_of_subject`) VALUES
(1, 1, 'dsdfsdfsdfs', 'jhgfdghj', 2342);

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_test_results`
--

CREATE TABLE `applicant_test_results` (
  `id_result` int(11) NOT NULL,
  `id_application` int(255) NOT NULL,
  `recommended_direction_id` int(11) DEFAULT NULL,
  `test_date` date DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `educational_direction`
--

CREATE TABLE `educational_direction` (
  `id_direction` int(11) NOT NULL,
  `id_skill` int(255) NOT NULL,
  `code` varchar(20) DEFAULT NULL COMMENT 'Код направления, например 09.03.03',
  `name` varchar(255) DEFAULT NULL COMMENT 'Название направления, например разработчики веб и мультимедия'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employers`
--

CREATE TABLE `employers` (
  `id_employer` int(11) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employer_staff`
--

CREATE TABLE `employer_staff` (
  `id_staff` int(11) NOT NULL,
  `id_employer` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `father_applicant`
--

CREATE TABLE `father_applicant` (
  `id_father` int(255) NOT NULL,
  `id_application` int(255) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `passport_number` int(10) DEFAULT NULL,
  `passport_series` int(10) DEFAULT NULL,
  `passport_unit_code` int(10) DEFAULT NULL,
  `passport_date_issues` date DEFAULT NULL,
  `income_level` varchar(255) DEFAULT NULL,
  `snils` int(100) DEFAULT NULL,
  `residential_address` varchar(200) DEFAULT NULL,
  `registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `links_to_social_networks_1` varchar(255) NOT NULL,
  `links_to_social_networks_2` varchar(255) NOT NULL,
  `source_of_information_2` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `mother_applicant`
--

CREATE TABLE `mother_applicant` (
  `id_mother` int(255) NOT NULL,
  `id_application` int(255) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `passport_number` int(10) DEFAULT NULL,
  `passport_series` int(10) DEFAULT NULL,
  `passport_unit_code` int(10) DEFAULT NULL,
  `passport_date_issues` date DEFAULT NULL,
  `income_level` varchar(255) DEFAULT NULL,
  `snils` int(100) DEFAULT NULL,
  `residential_address` varchar(200) DEFAULT NULL,
  `registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `links_to_social_networks_1` varchar(255) NOT NULL,
  `links_to_social_networks_2` varchar(255) NOT NULL,
  `source_of_information_2` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `personal_achievements`
--

CREATE TABLE `personal_achievements` (
  `id_achievements` int(255) NOT NULL,
  `id_application` int(255) DEFAULT NULL,
  `name_achievements` varchar(255) NOT NULL,
  `score_achievements` int(11) NOT NULL DEFAULT 0,
  `document_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `skills`
--

CREATE TABLE `skills` (
  `id_skill` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT 'Название скилла, например разработчик чат ботов',
  `type` varchar(50) DEFAULT 'Hard Skills' COMMENT 'тип скилла Hard, Soft или Digital'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `test_questions`
--

CREATE TABLE `test_questions` (
  `id_question` int(11) NOT NULL,
  `name_subject` varchar(255) DEFAULT NULL,
  `question_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `universities`
--

CREATE TABLE `universities` (
  `id_university` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `short_name` varchar(100) DEFAULT NULL,
  `description` text NOT NULL,
  `website` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university_program`
--

CREATE TABLE `university_program` (
  `id_program` int(11) NOT NULL,
  `id_university` int(11) DEFAULT NULL,
  `id_direction` int(11) DEFAULT NULL,
  `program_name` varchar(255) DEFAULT NULL,
  `ege_score` int(3) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university_staff`
--

CREATE TABLE `university_staff` (
  `id_staff` int(11) NOT NULL,
  `id_university` int(11) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `vacancies`
--

CREATE TABLE `vacancies` (
  `id_vacancy` int(11) NOT NULL,
  `id_employer` int(11) NOT NULL,
  `id_direction` int(11) NOT NULL COMMENT 'Требуемое направление образования',
  `profession_name` varchar(255) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `admission_of_the_applicant`
--
ALTER TABLE `admission_of_the_applicant`
  ADD PRIMARY KEY (`id_admission`),
  ADD KEY `ID_application_index_admission` (`id_application`),
  ADD KEY `fk_id_certificate_in_admission_of_the_applicant` (`id_certificate`),
  ADD KEY `fk_id_result_in_admission_of_the_applicant` (`id_result`);

--
-- Индексы таблицы `applicants`
--
ALTER TABLE `applicants`
  ADD PRIMARY KEY (`id_application`),
  ADD UNIQUE KEY `ID_application_index_snils` (`snils`),
  ADD KEY `ID_application_index_Last_Name` (`last_name`);

--
-- Индексы таблицы `applicant_certificate`
--
ALTER TABLE `applicant_certificate`
  ADD PRIMARY KEY (`id_certificate`),
  ADD KEY `ID_application_index_certificate` (`id_application`);

--
-- Индексы таблицы `applicant_test_results`
--
ALTER TABLE `applicant_test_results`
  ADD PRIMARY KEY (`id_result`),
  ADD KEY `result_application` (`id_application`);

--
-- Индексы таблицы `educational_direction`
--
ALTER TABLE `educational_direction`
  ADD PRIMARY KEY (`id_direction`),
  ADD KEY `direction_code` (`code`),
  ADD KEY `indx_id_competence_in_educational_direction` (`id_skill`);

--
-- Индексы таблицы `employers`
--
ALTER TABLE `employers`
  ADD PRIMARY KEY (`id_employer`),
  ADD KEY `company_name` (`company_name`);

--
-- Индексы таблицы `employer_staff`
--
ALTER TABLE `employer_staff`
  ADD PRIMARY KEY (`id_staff`),
  ADD KEY `employer_staff_email` (`email`),
  ADD KEY `employer_staff_Last_Name` (`last_name`),
  ADD KEY `employer_staff_emp` (`id_employer`);

--
-- Индексы таблицы `father_applicant`
--
ALTER TABLE `father_applicant`
  ADD PRIMARY KEY (`id_father`),
  ADD KEY `ID_application_index_father` (`id_application`);

--
-- Индексы таблицы `mother_applicant`
--
ALTER TABLE `mother_applicant`
  ADD PRIMARY KEY (`id_mother`),
  ADD KEY `ID_application_index_mother` (`id_application`);

--
-- Индексы таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  ADD PRIMARY KEY (`id_achievements`),
  ADD KEY `idx_application` (`id_application`);

--
-- Индексы таблицы `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id_skill`),
  ADD KEY `indx_name_competention` (`name`);

--
-- Индексы таблицы `test_questions`
--
ALTER TABLE `test_questions`
  ADD PRIMARY KEY (`id_question`);

--
-- Индексы таблицы `universities`
--
ALTER TABLE `universities`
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
-- Индексы таблицы `vacancies`
--
ALTER TABLE `vacancies`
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
  MODIFY `id_admission` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicants`
--
ALTER TABLE `applicants`
  MODIFY `id_application` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `applicant_certificate`
--
ALTER TABLE `applicant_certificate`
  MODIFY `id_certificate` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `applicant_test_results`
--
ALTER TABLE `applicant_test_results`
  MODIFY `id_result` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `educational_direction`
--
ALTER TABLE `educational_direction`
  MODIFY `id_direction` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `employers`
--
ALTER TABLE `employers`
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
  MODIFY `id_father` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `mother_applicant`
--
ALTER TABLE `mother_applicant`
  MODIFY `id_mother` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  MODIFY `id_achievements` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `skills`
--
ALTER TABLE `skills`
  MODIFY `id_skill` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `test_questions`
--
ALTER TABLE `test_questions`
  MODIFY `id_question` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `universities`
--
ALTER TABLE `universities`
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
-- AUTO_INCREMENT для таблицы `vacancies`
--
ALTER TABLE `vacancies`
  MODIFY `id_vacancy` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `admission_of_the_applicant`
--
ALTER TABLE `admission_of_the_applicant`
  ADD CONSTRAINT `fk_id_applicant_in_admission_of_the_applicant` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_id_certificate_in_admission_of_the_applicant` FOREIGN KEY (`id_certificate`) REFERENCES `applicant_certificate` (`id_certificate`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_id_result_in_admission_of_the_applicant` FOREIGN KEY (`id_result`) REFERENCES `applicant_test_results` (`id_result`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `applicant_certificate`
--
ALTER TABLE `applicant_certificate`
  ADD CONSTRAINT `fk_id_applicant_in_applicant_certificate` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `applicant_test_results`
--
ALTER TABLE `applicant_test_results`
  ADD CONSTRAINT `fk_id_applicant_in_applicant_test_results` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `educational_direction`
--
ALTER TABLE `educational_direction`
  ADD CONSTRAINT `fk_id_competencies` FOREIGN KEY (`id_skill`) REFERENCES `skills` (`id_skill`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `employer_staff`
--
ALTER TABLE `employer_staff`
  ADD CONSTRAINT `id_employer_in_employer_staff` FOREIGN KEY (`id_employer`) REFERENCES `employers` (`id_employer`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `father_applicant`
--
ALTER TABLE `father_applicant`
  ADD CONSTRAINT `fk_id_application_in_father_applicant` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `mother_applicant`
--
ALTER TABLE `mother_applicant`
  ADD CONSTRAINT `fk_id_application_in_mother_applicant` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  ADD CONSTRAINT `fk_id_application_in_personal_achievements` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `university_program`
--
ALTER TABLE `university_program`
  ADD CONSTRAINT `fk_id_university_in_university_program` FOREIGN KEY (`id_university`) REFERENCES `universities` (`id_university`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `university_staff`
--
ALTER TABLE `university_staff`
  ADD CONSTRAINT `fk_id_university_in_university_staff` FOREIGN KEY (`id_university`) REFERENCES `universities` (`id_university`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `vacancies`
--
ALTER TABLE `vacancies`
  ADD CONSTRAINT `fk_id_employer_in_vacancies` FOREIGN KEY (`id_employer`) REFERENCES `employers` (`id_employer`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_direction_in_vacance` FOREIGN KEY (`id_direction`) REFERENCES `educational_direction` (`id_direction`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
