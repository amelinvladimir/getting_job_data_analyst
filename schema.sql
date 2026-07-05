-- Учебная БД: Банковская система скоринга
-- Таблица 1: Клиенты
CREATE TABLE clients (
  id SERIAL PRIMARY KEY,
  full_name TEXT,
  birth_year INT,
  gender VARCHAR(10),
  city TEXT,
  region TEXT,
  income NUMERIC(12,2),
  employment_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT NOW()
);

-- Таблица 2: Кредитные заявки
CREATE TABLE loan_applications (
  id SERIAL PRIMARY KEY,
  client_id INT REFERENCES clients(id),
  loan_amount NUMERIC(12,2),
  loan_term_months INT,
  application_date TIMESTAMP DEFAULT NOW(),
  status VARCHAR(20) CHECK (status IN ('submitted', 'processing', 'approved', 'rejected')),
  scoring_risk_level VARCHAR(10) CHECK (scoring_risk_level IN ('low', 'medium', 'high')),
  scoring_reason TEXT, -- Причина решения (может быть NULL)
  score_model_version VARCHAR(10) -- Версия модели скоринга
);

-- Таблица 3: Доп. проверка (например, 90 дней после выдачи)
CREATE TABLE repayment_monitoring (
  id SERIAL PRIMARY KEY,
  application_id INT REFERENCES loan_applications(id),
  expected_repayment_date DATE,
  actual_repayment_date DATE,
  repayment_status VARCHAR(20) CHECK (repayment_status IN ('on_time', 'delayed', 'defaulted')),
  days_late INT
);

-- Таблица 4: Информация о доходах (от внешнего источника)
CREATE TABLE external_income_data (
  client_id INT REFERENCES clients(id),
  source VARCHAR(50), -- 'tax', 'bank_statement', 'self_reported'
  reported_income NUMERIC(12,2),
  verification_status VARCHAR(20),
  verified_at TIMESTAMP,
  UNIQUE(client_id, source)
);

-- Таблица 5: Активность клиента в интернет-банке
CREATE TABLE digital_activity (
  client_id INT REFERENCES clients(id),
  login_count_30d INT,
  last_login TIMESTAMP,
  device_type VARCHAR(20),
  has_app BOOLEAN,
  sms_enabled BOOLEAN
);

-- Таблица 6: Сотрудники (эксперты скоринга)
CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  emp_name TEXT,
  department VARCHAR(50),
  hire_date DATE,
  experience_years INT
);

-- Таблица 7: Журнал решений по заявкам (кто и когда одобрил/отклонил)
CREATE TABLE scoring_reviews (
  id SERIAL PRIMARY KEY,
  application_id INT REFERENCES loan_applications(id),
  employee_id INT REFERENCES employees(id),
  decision_timestamp TIMESTAMP DEFAULT NOW(),
  notes TEXT -- Может быть NULL, что проблема
);

-- Таблица 8: История изменения статуса заявки
CREATE TABLE application_status_log (
  id SERIAL PRIMARY KEY,
  application_id INT REFERENCES loan_applications(id),
  old_status VARCHAR(20),
  new_status VARCHAR(20),
  changed_at TIMESTAMP DEFAULT NOW(),
  changed_by_employee_id INT REFERENCES employees(id)
);

-- Таблица 9: Кампании и маркетинговые источники
CREATE TABLE marketing_campaigns (
  id SERIAL PRIMARY KEY,
  campaign_name TEXT,
  channel VARCHAR(50), -- email, social, search, referral
  start_date DATE,
  end_date DATE,
  cost_usd NUMERIC(10,2)
);

-- Таблица 10: Отслеживание источника заявки
CREATE TABLE application_sources (
  application_id INT REFERENCES loan_applications(id),
  campaign_id INT REFERENCES marketing_campaigns(id),
  referrer_url TEXT,
  utm_source TEXT,
  utm_medium TEXT,
  channel_guess VARCHAR(50) -- Автоопределённый канал, может не совпадать
);