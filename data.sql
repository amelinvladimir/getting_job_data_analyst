-- Учебные данные: Банковский скоринг
-- Симулированы с нереалистичными особенностями для тренировки аналитиков

-- 1. Сотрудники (некоторые новые, некоторые с ошибками)
INSERT INTO employees (emp_name, department, hire_date, experience_years) VALUES
('Елена Морозова', 'scoring', '2020-01-10', 7),
('Денис Кузнецов', 'scoring', '2022-03-15', 2),
('Анна Петрова', 'scoring', '2023-06-01', 1),
('Иван Соколов', 'call_center', '2021-11-05', 3);

-- 2. Клиенты (с анамолиями: 3 клиента с годом рождения 1500, пропуски ФИО, и т.п.)
INSERT INTO clients (full_name, birth_year, gender, city, region, income, employment_type) VALUES
('Алексей Волков', 1990, 'M', 'Москва', 'Московская', 80000, 'full_time'),
('Мария Семёнова', 1985, 'F', 'Санкт-Петербург', 'Ленинградская', 75000, 'full_time'),
('Дмитрий Орлов', 1992, 'M', 'Екатеринбург', 'Свердловская', 60000, 'part_time'),
('Наталья Фролова', 1978, 'F', 'Новосибирск', 'Новосибирская', 70000, 'self_employed'),
('Константин Белов', 1987, 'M', 'Казань', 'Татарстан', 50000, 'unemployed'),
(NULL, 1500, 'M', 'Москва', 'Московская', 100000, 'full_time'),
(NULL, 1500, 'F', 'Москва', 'Московская', 110000, 'full_time'),
(NULL, 1500, 'M', 'Москва', 'Московская', 95000, 'full_time'), -- известная ошибка валидатора
('Олег Титов', 1995, 'M', 'Пермь', 'Пермский', 55000, 'part_time'),
('Елена Козлова', 1983, 'F', 'Самара', 'Самарская', 62000, 'full_time'),
('Сергей Волков', 2005, 'M', 'Воронеж', 'Воронежская', 0, 'student');

-- 3. Доходы по внешним источникам (не совпадают с заявленными)
INSERT INTO external_income_data (client_id, source, reported_income, verification_status, verified_at) VALUES
(1, 'tax', 78000, 'verified', '2026-05-12'),
(2, 'bank_statement', 72000, 'partial', '2026-05-13'),
(3, 'self_reported', 65000, 'unverified', NULL),
(4, 'tax', 71000, 'verified', '2026-05-10'),
(1, 'self_reported', 90000, 'unverified', NULL); -- Две записи — противоречие!

-- 4. Активность в интернет-банке (кто активен)
INSERT INTO digital_activity (client_id, login_count_30d, last_login, device_type, has_app, sms_enabled) VALUES
(1, 15, '2026-06-28', 'mobile', TRUE, TRUE),
(2, 8, '2026-06-25', 'desktop', TRUE, FALSE),
(3, 2, '2026-06-20', 'tablet', FALSE, TRUE),
(4, 0, NULL, NULL, FALSE, FALSE),
(5, 5, '2026-06-18', 'mobile', TRUE, TRUE),
(11, 10, '2026-06-29', 'mobile', TRUE, TRUE);

-- 5. Заявки на кредит (с аномалиями)
INSERT INTO loan_applications (client_id, loan_amount, loan_term_months, application_date, status, scoring_risk_level, scoring_reason, score_model_version) VALUES
(1, 500000, 60, '2026-06-10', 'approved', 'low', 'good history', 'v2.1'),
(2, 300000, 36, '2026-06-11', 'approved', 'medium', 'stable income', 'v2.1'),
(3, 700000, 84, '2026-06-12', 'rejected', 'high', 'high debt ratio', 'v2.1'),
(4, 400000, 48, '2026-06-12', 'approved', 'low', 'verified income', 'v2.0'),
(5, 350000, 36, '2026-06-15', 'rejected', 'high', NULL, 'v2.1'), -- Не указана причина → подозрительно
(6, 200000, 24, '2026-06-05', 'submitted', 'high', 'income mismatch', 'v2.1'),
(7, 250000, 36, '2026-06-06', 'submitted', 'high', 'income mismatch', 'v2.1'),
(8, 300000, 48, '2026-06-07', 'submitted', 'high', 'income mismatch', 'v2.1'),
(9, 180000, 24, '2026-06-16', 'rejected', 'medium', 'low digital activity', 'v2.1'),
(10, 600000, 72, '2026-06-18', 'approved', 'medium', 'high income', 'v2.1'),
(11, 450000, 60, '2026-06-20', 'approved', 'low', 'young student - low amount', 'v2.1');

-- 6. Журнал решений (15% без объяснения — июньская ошибка)
INSERT INTO scoring_reviews (application_id, employee_id, notes) VALUES
(1, 1, 'Клиент проверен, всё ок'),
(2, 1, 'Соответствует профилю'),
(3, 2, NULL), -- Ошибка: не заполнено
(4, 3, 'Принято в автоматическом режиме'),
(5, 2, NULL), -- Ещё одно пустое
(8, 1, 'Повторный клиент'),
(11, 3, NULL); -- Намеренно: 3 из 7 записей за июнь без notes

-- 7. Лог статусов (заявка может менять статус)
INSERT INTO application_status_log (application_id, old_status, new_status, changed_at, changed_by_employee_id) VALUES
(1, 'submitted', 'processing', '2026-06-10', 1),
(1, 'processing', 'approved', '2026-06-11', 1),
(2, 'submitted', 'approved', '2026-06-11', 2),
(5, 'submitted', 'processing', '2026-06-15', 2),
(5, 'processing', 'rejected', '2026-06-16', 2),
(11, 'submitted', 'approved', '2026-06-20', 3);

-- 8. Мониторинг погашений (некоторые в дефолте)
INSERT INTO repayment_monitoring (application_id, expected_repayment_date, actual_repayment_date, repayment_status, days_late) VALUES
(1, '2026-07-10', '2026-07-10', 'on_time', 0),
(2, '2026-07-11', '2026-07-15', 'delayed', 4),
(4, '2026-07-12', '2026-07-30', 'delayed', 18),
(10, '2026-07-18', NULL, 'defaulted', 30);

-- 9. Маркетинговые кампании
INSERT INTO marketing_campaigns (campaign_name, channel, start_date, end_date, cost_usd) VALUES
('Лето с кредитом', 'social', '2026-06-01', '2026-06-30', 15000),
('Молодежная ипотека', 'search', '2026-06-05', '2026-06-25', 22000),
('Рефинансирование', 'email', '2026-05-15', '2026-06-15', 8000);

-- 10. Источники заявок (несоответствие каналов)
INSERT INTO application_sources (application_id, campaign_id, referrer_url, utm_source, utm_medium, channel_guess) VALUES
(1, 1, 'https://vk.com/bank_ad', 'vk', 'social', 'social'),
(2, 2, 'https://google.com', 'google', 'cpc', 'search'),
(3, NULL, 'direct', NULL, NULL, 'direct'),
(9, 1, 'https://vk.com', 'vk', 'social', 'search'), -- подделка UTMs
(11, 3, 'https://mail.ru', 'email_newsletter', 'email', 'social'); -- логично, что ошибка

-- Индексы для производительности
CREATE INDEX idx_clients_region ON clients(region);
CREATE INDEX idx_applications_date ON loan_applications(application_date);
CREATE INDEX idx_app_status_app ON application_status_log(application_id);
CREATE INDEX idx_repayment_app ON repayment_monitoring(application_id);