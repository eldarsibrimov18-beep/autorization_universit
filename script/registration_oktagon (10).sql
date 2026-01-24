-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Янв 18 2026 г., 14:05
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
  `id_certificate` int(255) NOT NULL,
  `id_result` int(255) NOT NULL,
  `form_of_education` varchar(255) NOT NULL,
  `basis_of_admission` varchar(255) NOT NULL,
  `enrolled` enum('Да','Нет') NOT NULL DEFAULT 'Нет'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicants`
--

CREATE TABLE `applicants` (
  `id_application` int(255) NOT NULL,
  `login` varchar(100) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `passport_number` int(11) DEFAULT NULL,
  `passport_series` int(11) DEFAULT NULL,
  `passport_unit_code` int(11) DEFAULT NULL,
  `passport_date_issues` date DEFAULT NULL,
  `snils` varchar(100) DEFAULT NULL,
  `type_of_certificate_diploma` varchar(40) DEFAULT NULL,
  `the_need_for_a_dormitory` varchar(40) DEFAULT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `residential_address` varchar(200) DEFAULT NULL,
  `registration_address` varchar(200) DEFAULT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `source_of_information` varchar(255) DEFAULT NULL,
  `token` varchar(255) NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `token_created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_certificate`
--

CREATE TABLE `applicant_certificate` (
  `id_certificate` int(11) NOT NULL,
  `id_application` int(255) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `score_of_subject` decimal(65,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_educations`
--

CREATE TABLE `applicant_educations` (
  `id_completed_educational` int(11) NOT NULL,
  `id_application` int(255) NOT NULL,
  `institution_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_selected_directions`
--

CREATE TABLE `applicant_selected_directions` (
  `id_selected_directions` int(11) NOT NULL,
  `id_application` int(255) NOT NULL,
  `id_direction` int(11) NOT NULL,
  `priority` bigint(20) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `applicant_test_results`
--

CREATE TABLE `applicant_test_results` (
  `id_result` int(11) NOT NULL,
  `id_exam` int(255) NOT NULL,
  `total_number_of_points` decimal(65,0) NOT NULL,
  `recommended_direction_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `educational_direction`
--

CREATE TABLE `educational_direction` (
  `id_direction` int(11) NOT NULL,
  `id_skill` int(255) NOT NULL,
  `code` varchar(20) NOT NULL COMMENT 'Код направления',
  `name` varchar(255) NOT NULL COMMENT 'Название направления'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employers`
--

CREATE TABLE `employers` (
  `id_employer` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `industry` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `employer_staff`
--

CREATE TABLE `employer_staff` (
  `id_staff` int(11) NOT NULL,
  `id_employer` int(11) DEFAULT NULL,
  `login` varchar(255) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `token_created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `exams`
--

CREATE TABLE `exams` (
  `id_exam` int(255) NOT NULL,
  `id_application` int(255) NOT NULL,
  `id_question` int(255) NOT NULL,
  `quantity_of_points` decimal(65,0) NOT NULL,
  `exam_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `guardians`
--

CREATE TABLE `guardians` (
  `id_guardian` int(255) NOT NULL,
  `id_application` int(255) NOT NULL,
  `relation_type` enum('father','mother','guardian','other') NOT NULL DEFAULT 'guardian',
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `passport_number` int(11) NOT NULL,
  `passport_series` int(11) NOT NULL,
  `passport_unit_code` int(11) NOT NULL,
  `passport_date_issues` date NOT NULL,
  `income_level` varchar(255) NOT NULL,
  `snils` int(100) NOT NULL,
  `residential_address` varchar(200) NOT NULL,
  `registration_address` varchar(200) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `personal_achievements`
--

CREATE TABLE `personal_achievements` (
  `id_achievements` int(255) NOT NULL,
  `id_application` int(255) NOT NULL,
  `name_achievements` varchar(255) NOT NULL,
  `score_achievements` bigint(20) NOT NULL DEFAULT 0,
  `document_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `skills`
--

CREATE TABLE `skills` (
  `id_skill` int(11) NOT NULL,
  `name` varchar(255) NOT NULL COMMENT 'Название скилла',
  `type` varchar(50) NOT NULL DEFAULT 'Hard Skills'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `social_links`
--

CREATE TABLE `social_links` (
  `id_social_links` int(11) NOT NULL,
  `entity_id` int(255) NOT NULL COMMENT 'Выбирите id_applicant или id_guard',
  `entity_type` enum('applicant','guardian') NOT NULL,
  `link_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Триггеры `social_links`
--
DELIMITER $$
CREATE TRIGGER `check_social_links_fk_insert` BEFORE INSERT ON `social_links` FOR EACH ROW BEGIN
  IF NEW.entity_type = 'applicant' AND NOT EXISTS (SELECT 1 FROM `applicants` WHERE `id_application` = NEW.entity_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid applicant ID';
  ELSEIF NEW.entity_type = 'guardian' AND NOT EXISTS (SELECT 1 FROM `guardians` WHERE `id_guardian` = NEW.entity_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid guardian ID';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `check_social_links_fk_update` BEFORE UPDATE ON `social_links` FOR EACH ROW BEGIN
  IF NEW.entity_type = 'applicant' AND NOT EXISTS (SELECT 1 FROM `applicants` WHERE `id_application` = NEW.entity_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid applicant ID';
  ELSEIF NEW.entity_type = 'guardian' AND NOT EXISTS (SELECT 1 FROM `guardians` WHERE `id_guardian` = NEW.entity_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid guardian ID';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `test_questions`
--

CREATE TABLE `test_questions` (
  `id_question` int(11) NOT NULL,
  `name_subject` varchar(255) NOT NULL,
  `question_text` text NOT NULL,
  `right_answer` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `universities`
--

CREATE TABLE `universities` (
  `id_university` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `short_name` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT 'Наш университет...',
  `website` varchar(255) NOT NULL DEFAULT 'https://yandex.ru',
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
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
  `ege_score` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `university_staff`
--

CREATE TABLE `university_staff` (
  `id_staff` int(11) NOT NULL,
  `id_university` int(11) DEFAULT NULL,
  `login` varchar(255) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `token_created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `vacancies`
--

CREATE TABLE `vacancies` (
  `id_vacancy` int(11) NOT NULL,
  `id_employer` int(11) NOT NULL,
  `id_direction` int(11) NOT NULL COMMENT 'Требуемое направление образования',
  `profession_name` varchar(255) NOT NULL,
  `salary` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `admission_of_the_applicant`
--
ALTER TABLE `admission_of_the_applicant`
  ADD PRIMARY KEY (`id_admission`),
  ADD KEY `fk_id_certificate_in_admission_of_the_applicant` (`id_certificate`),
  ADD KEY `fk_id_result_in_admission_of_the_applicant` (`id_result`),
  ADD KEY `fk_id_applicant_in_admission_of_the_applicant` (`id_application`);

--
-- Индексы таблицы `applicants`
--
ALTER TABLE `applicants`
  ADD PRIMARY KEY (`id_application`),
  ADD UNIQUE KEY `indx_phone_and_email_in_applicants` (`phone`,`email`),
  ADD UNIQUE KEY `ID_application_index_snils` (`snils`),
  ADD KEY `ID_application_index_Last_Name` (`last_name`);

--
-- Индексы таблицы `applicant_certificate`
--
ALTER TABLE `applicant_certificate`
  ADD PRIMARY KEY (`id_certificate`),
  ADD KEY `indx_item_name_in_applicant_certificate` (`item_name`),
  ADD KEY `id_applicant_in_applicant_certificate` (`id_application`);

--
-- Индексы таблицы `applicant_educations`
--
ALTER TABLE `applicant_educations`
  ADD PRIMARY KEY (`id_completed_educational`),
  ADD KEY `fk_id_application_in_applicant_educations` (`id_application`);

--
-- Индексы таблицы `applicant_selected_directions`
--
ALTER TABLE `applicant_selected_directions`
  ADD PRIMARY KEY (`id_selected_directions`),
  ADD KEY `fk_id_direction_in_selected_directions` (`id_direction`),
  ADD KEY `fk_id_applicant_in_applicant_selected_directions` (`id_application`),
  ADD KEY `uniq_admission_priority` (`priority`) USING BTREE;

--
-- Индексы таблицы `applicant_test_results`
--
ALTER TABLE `applicant_test_results`
  ADD PRIMARY KEY (`id_result`),
  ADD KEY `result_application` (`id_exam`),
  ADD KEY `indx_recommended_direction_id` (`recommended_direction_id`);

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
-- Индексы таблицы `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`id_exam`),
  ADD KEY `id_applicant_in_exams` (`id_application`),
  ADD KEY `id_question_in_exams` (`id_question`);

--
-- Индексы таблицы `guardians`
--
ALTER TABLE `guardians`
  ADD PRIMARY KEY (`id_guardian`),
  ADD KEY `ID_application_index_father` (`id_application`);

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
-- Индексы таблицы `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id_social_links`),
  ADD KEY `idx_entity` (`entity_id`,`entity_type`),
  ADD KEY `indx_id_entity_in_social_links` (`entity_id`);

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
  MODIFY `id_application` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicant_educations`
--
ALTER TABLE `applicant_educations`
  MODIFY `id_completed_educational` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `applicant_selected_directions`
--
ALTER TABLE `applicant_selected_directions`
  MODIFY `id_selected_directions` int(11) NOT NULL AUTO_INCREMENT;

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
-- AUTO_INCREMENT для таблицы `exams`
--
ALTER TABLE `exams`
  MODIFY `id_exam` int(255) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `guardians`
--
ALTER TABLE `guardians`
  MODIFY `id_guardian` int(255) NOT NULL AUTO_INCREMENT;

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
-- AUTO_INCREMENT для таблицы `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id_social_links` int(11) NOT NULL AUTO_INCREMENT;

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
  ADD CONSTRAINT `id_applicant_in_applicant_certificate` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `applicant_educations`
--
ALTER TABLE `applicant_educations`
  ADD CONSTRAINT `fk_id_application_in_applicant_educations` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `applicant_selected_directions`
--
ALTER TABLE `applicant_selected_directions`
  ADD CONSTRAINT `fk_id_applicant_in_applicant_selected_directions` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_id_direction_in_selected_directions` FOREIGN KEY (`id_direction`) REFERENCES `educational_direction` (`id_direction`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `applicant_test_results`
--
ALTER TABLE `applicant_test_results`
  ADD CONSTRAINT `fk_id_direction_in_applicant_test_results` FOREIGN KEY (`recommended_direction_id`) REFERENCES `educational_direction` (`id_direction`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_id_exam_in_applicant_test_results` FOREIGN KEY (`id_exam`) REFERENCES `exams` (`id_exam`) ON DELETE CASCADE ON UPDATE CASCADE;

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
-- Ограничения внешнего ключа таблицы `exams`
--
ALTER TABLE `exams`
  ADD CONSTRAINT `id_applicant_in_exams` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_question_in_exams` FOREIGN KEY (`id_question`) REFERENCES `test_questions` (`id_question`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `guardians`
--
ALTER TABLE `guardians`
  ADD CONSTRAINT `fk_id_application_in_guardians` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `personal_achievements`
--
ALTER TABLE `personal_achievements`
  ADD CONSTRAINT `fk_id_application_in_personal_achievements` FOREIGN KEY (`id_application`) REFERENCES `applicants` (`id_application`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `university_program`
--
ALTER TABLE `university_program`
  ADD CONSTRAINT `fk_id_direction_in_university_program` FOREIGN KEY (`id_direction`) REFERENCES `educational_direction` (`id_direction`) ON DELETE CASCADE ON UPDATE CASCADE,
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
