# Описание таблиц учебной БД (Банковская тематика)

## 1. Таблица `clients` — Основная информация о клиентах

| Поле | Тип | Описание |
|------|-----|----------|
| `id` | SERIAL (PK) | Уникальный идентификатор клиента |
| `full_name` | TEXT | ФИО клиента (может быть NULL) |
| `birth_year` | INT | Год рождения (включает аномалии: 1500) |
| `gender` | VARCHAR(10) | Пол ('M', 'F') |
| `city` | TEXT | Город проживания |
| `region` | TEXT | Регион (для анализа по регионам) |
| `income` | NUMERIC(12,2) | Доход (в рублях) |
| `employment_type` | VARCHAR(50) | Тип занятости ('full_time', 'part_time', 'self_employed', 'unemployed', 'student') |
| `created_at` | TIMESTAMP | Дата добавления записи |

> ⚠️ **Аномалии**: 3 записи с `birth_year = 1500`, 3 записи с `full_name = NULL` — ошибка в форме.

---

## 2. Таблица `loan_applications` — Заявки на кредит

| Поле | Тип | Описание |
|------|-----|----------|
| `id` | SERIAL (PK) | Уникальный ID заявки |
| `client_id` | INT (FK) | Ссылка на `clients.id` |
| `loan_amount` | NUMERIC(12,2) | Сумма кредита |
| `loan_term_months` | INT | Срок (мес) |
| `application_date` | TIMESTAMP | Дата подачи |
| `status` | VARCHAR(20) | 'submitted', 'processing', 'approved', 'rejected' |
| `scoring_risk_level` | VARCHAR(10) | 'low', 'medium', 'high' |
| `scoring_reason` | TEXT | Причина решения (может быть NULL — это проблема) |
| `score_model_version` | VARCHAR(10) | Версия модели скоринга |

> 📌 **Гипотеза**: высокая доля `scoring_reason = NULL` -> ошибка в процессе (можно проверить по дате).

---

## 3. Таблица `repayment_monitoring` — Мониторинг погашений

| Поле | Тип | Описание |
|------|-----|----------|
| `application_id` | INT (FK) | Ссылка на `loan_applications.id` |
| `expected_repayment_date` | DATE | Ожидаемая дата |
| `actual_repayment_date` | DATE | Фактическая |
| `repayment_status` | VARCHAR(20) | 'on_time', 'delayed', 'defaulted' |
| `days_late` | INT | Кол-во дней задержки |

> 💡 Позволяет проверять связь между скорингом и фактическим поведением.

---

## 4. Таблица `external_income_data` — Внешняя проверка дохода

| Поле | Тип | Описание |
|------|-----|----------|
| `client_id` | INT (FK) | Ссылка на клиента |
| `source` | VARCHAR(50) | Источник дохода ('tax', 'bank_statement', 'self_reported') |
| `reported_income` | NUMERIC(12,2) | Сообщённый доход |
| `verification_status` | VARCHAR(20) | 'verified', 'partial', 'unverified' |
| `verified_at` | TIMESTAMP | Дата верификации |

> ⚠️ **Конфликт**: у одного клиента может быть два `reported_income` от разных источников (например, `self_reported` vs `tax`).


---

## 5. Таблица `digital_activity` — Цифровая активность

| Поле | Тип | Описание |
|------|-----|----------|
| `client_id` | INT (FK) | Ссылка на клиента |
| `login_count_30d` | INT | Кол-во входов за 30 дней |
| `last_login` | TIMESTAMP | Последний вход |
| `device_type` | VARCHAR(20) | 'mobile', 'desktop', 'tablet' |
| `has_app` | BOOLEAN | Установлено ли мобильное приложение |
| `sms_enabled` | BOOLEAN | Включено ли SMS-оповещение |

> ✅ Позволяет строить гипотезу: «активные пользователи = более надёжные».

---

## 6. Таблица `employees` — Сотрудники банка

| Поле | Тип | Описание |
|------|-----|----------|
| `id` | SERIAL (PK) | Уникальный ID |
| `emp_name` | TEXT | Имя сотрудника |
| `department` | VARCHAR(50) | Отдел ('scoring', 'call_center') |
| `hire_date` | DATE | Дата найма |
| `experience_years` | INT | Стаж |

> 💡 Новые сотрудники (experience_years < 2) чаще оставляют `notes = NULL`.

---

## 7. Таблица `scoring_reviews` — Решения по заявкам

| Поле | Тип | Описание |
|------|-----|----------|
| `id` | SERIAL (PK) | ID решения |
| `application_id` | INT (FK) | Ссылка на заявку |
| `employee_id` | INT (FK) | Кто принял решение |
| `decision_timestamp` | TIMESTAMP | Время решения |
| `notes` | TEXT | Комментарий (может быть NULL — это ошибка!) |

> ⚠️ **Важная аномалия**: 3 из 7 решений за июнь не имеют `notes` → можно найти связь с сотрудником/датой.

---

## 8. Таблица `application_status_log` — История статусов

| Поле | Тип | Описание |
|------|-----|----------|
| `application_id` | INT (FK) | Ссылка на заявку |
| `old_status` | VARCHAR(20) | Было |
| `new_status` | VARCHAR(20) | Стало |
| `changed_at` | TIMESTAMP | Когда |
| `changed_by_employee_id` | INT (FK) | Кто изменил |

> 💡 Позволяет восстановить полную цепочку обработки заявки.

---

## 9. Таблица `marketing_campaigns` — Маркетинговые кампании

| Поле | Тип | Описание |
|------|-----|----------|
| `id` | SERIAL (PK) | ID кампании |
| `campaign_name` | TEXT | Название |
| `channel` | VARCHAR(50) | 'social', 'search', 'email' |
| `start_date` | DATE | |
| `end_date` | DATE | |
| `cost_usd` | NUMERIC(10,2) | Затраты |

---

## 10. Таблица `application_sources` — Откуда пришла заявка

| Поле | Тип | Описание |
|------|-----|----------|
| `application_id` | INT (FK) | Ссылка на заявку |
| `campaign_id` | INT (FK) | Ссылка на кампанию |
| `referrer_url` | TEXT | Источник |
| `utm_source` | TEXT | Параметр UTM |
| `utm_medium` | TEXT | Канал (email, social) |
| `channel_guess` | VARCHAR(50) | Канал, определённый автоматически (может не совпадать с UTM) |

> ⚠️ **Конфликт данных**: например, `utm_medium = email`, а `channel_guess = social` → ошибка в системе.

---

## 🔍 Подсказки для студентов
- Проверьте `COUNT(notes) IS NULL` в `scoring_reviews` по датам
- Сравните `income` из `clients` и `external_income_data`
- Найдите клиентов с `birth_year` = 1500 — откуда они?
- Посчитайте % заявок, где `channel_guess ≠ utm_medium` → может ли это искажать аналитику?