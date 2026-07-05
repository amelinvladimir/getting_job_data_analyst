--
-- PostgreSQL database dump
--

\restrict KMsjr2PTo9p1swvqgQU9ZP0fs4KCMMDhTm40oAu3Q83te3Om3pVF18RtujMokjE

-- Dumped from database version 15.18 (Debian 15.18-1.pgdg13+1)
-- Dumped by pg_dump version 15.18 (Debian 15.18-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: application_sources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.application_sources (
    application_id integer,
    campaign_id integer,
    referrer_url text,
    utm_source text,
    utm_medium text,
    channel_guess character varying(50)
);


--
-- Name: application_status_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.application_status_log (
    id integer NOT NULL,
    application_id integer,
    old_status character varying(20),
    new_status character varying(20),
    changed_at timestamp without time zone DEFAULT now(),
    changed_by_employee_id integer
);


--
-- Name: application_status_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.application_status_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: application_status_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.application_status_log_id_seq OWNED BY public.application_status_log.id;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    full_name text,
    birth_year integer,
    gender character varying(10),
    city text,
    region text,
    income numeric(12,2),
    employment_type character varying(50),
    created_at timestamp without time zone DEFAULT now()
);


--
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- Name: digital_activity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.digital_activity (
    client_id integer,
    login_count_30d integer,
    last_login timestamp without time zone,
    device_type character varying(20),
    has_app boolean,
    sms_enabled boolean
);


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    emp_name text,
    department character varying(50),
    hire_date date,
    experience_years integer
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: external_income_data; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.external_income_data (
    client_id integer,
    source character varying(50),
    reported_income numeric(12,2),
    verification_status character varying(20),
    verified_at timestamp without time zone
);


--
-- Name: loan_applications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.loan_applications (
    id integer NOT NULL,
    client_id integer,
    loan_amount numeric(12,2),
    loan_term_months integer,
    application_date timestamp without time zone DEFAULT now(),
    status character varying(20),
    scoring_risk_level character varying(10),
    scoring_reason text,
    score_model_version character varying(10),
    CONSTRAINT loan_applications_scoring_risk_level_check CHECK (((scoring_risk_level)::text = ANY ((ARRAY['low'::character varying, 'medium'::character varying, 'high'::character varying])::text[]))),
    CONSTRAINT loan_applications_status_check CHECK (((status)::text = ANY ((ARRAY['submitted'::character varying, 'processing'::character varying, 'approved'::character varying, 'rejected'::character varying])::text[])))
);


--
-- Name: loan_applications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.loan_applications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loan_applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.loan_applications_id_seq OWNED BY public.loan_applications.id;


--
-- Name: marketing_campaigns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marketing_campaigns (
    id integer NOT NULL,
    campaign_name text,
    channel character varying(50),
    start_date date,
    end_date date,
    cost_usd numeric(10,2)
);


--
-- Name: marketing_campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.marketing_campaigns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: marketing_campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.marketing_campaigns_id_seq OWNED BY public.marketing_campaigns.id;


--
-- Name: repayment_monitoring; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.repayment_monitoring (
    id integer NOT NULL,
    application_id integer,
    expected_repayment_date date,
    actual_repayment_date date,
    repayment_status character varying(20),
    days_late integer,
    CONSTRAINT repayment_monitoring_repayment_status_check CHECK (((repayment_status)::text = ANY ((ARRAY['on_time'::character varying, 'delayed'::character varying, 'defaulted'::character varying])::text[])))
);


--
-- Name: repayment_monitoring_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.repayment_monitoring_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: repayment_monitoring_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.repayment_monitoring_id_seq OWNED BY public.repayment_monitoring.id;


--
-- Name: scoring_reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scoring_reviews (
    id integer NOT NULL,
    application_id integer,
    employee_id integer,
    decision_timestamp timestamp without time zone DEFAULT now(),
    notes text
);


--
-- Name: scoring_reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.scoring_reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: scoring_reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.scoring_reviews_id_seq OWNED BY public.scoring_reviews.id;


--
-- Name: application_status_log id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_status_log ALTER COLUMN id SET DEFAULT nextval('public.application_status_log_id_seq'::regclass);


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: loan_applications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan_applications ALTER COLUMN id SET DEFAULT nextval('public.loan_applications_id_seq'::regclass);


--
-- Name: marketing_campaigns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_campaigns ALTER COLUMN id SET DEFAULT nextval('public.marketing_campaigns_id_seq'::regclass);


--
-- Name: repayment_monitoring id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repayment_monitoring ALTER COLUMN id SET DEFAULT nextval('public.repayment_monitoring_id_seq'::regclass);


--
-- Name: scoring_reviews id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scoring_reviews ALTER COLUMN id SET DEFAULT nextval('public.scoring_reviews_id_seq'::regclass);


--
-- Data for Name: application_sources; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.application_sources (application_id, campaign_id, referrer_url, utm_source, utm_medium, channel_guess) FROM stdin;
1	1	https://vk.com/bank_ad	vk	social	social
2	2	https://google.com	google	cpc	search
3	\N	direct	\N	\N	direct
9	1	https://vk.com	vk	social	search
11	3	https://mail.ru	email_newsletter	email	social
\.


--
-- Data for Name: application_status_log; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.application_status_log (id, application_id, old_status, new_status, changed_at, changed_by_employee_id) FROM stdin;
1	1	submitted	processing	2026-06-10 00:00:00	1
2	1	processing	approved	2026-06-11 00:00:00	1
3	2	submitted	approved	2026-06-11 00:00:00	2
4	5	submitted	processing	2026-06-15 00:00:00	2
5	5	processing	rejected	2026-06-16 00:00:00	2
6	11	submitted	approved	2026-06-20 00:00:00	3
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.clients (id, full_name, birth_year, gender, city, region, income, employment_type, created_at) FROM stdin;
1	Алексей Волков	1990	M	Москва	Московская	80000.00	full_time	2026-07-05 05:03:53.520807
2	Мария Семёнова	1985	F	Санкт-Петербург	Ленинградская	75000.00	full_time	2026-07-05 05:03:53.520807
3	Дмитрий Орлов	1992	M	Екатеринбург	Свердловская	60000.00	part_time	2026-07-05 05:03:53.520807
4	Наталья Фролова	1978	F	Новосибирск	Новосибирская	70000.00	self_employed	2026-07-05 05:03:53.520807
5	Константин Белов	1987	M	Казань	Татарстан	50000.00	unemployed	2026-07-05 05:03:53.520807
6	\N	1500	M	Москва	Московская	100000.00	full_time	2026-07-05 05:03:53.520807
7	\N	1500	F	Москва	Московская	110000.00	full_time	2026-07-05 05:03:53.520807
8	\N	1500	M	Москва	Московская	95000.00	full_time	2026-07-05 05:03:53.520807
9	Олег Титов	1995	M	Пермь	Пермский	55000.00	part_time	2026-07-05 05:03:53.520807
10	Елена Козлова	1983	F	Самара	Самарская	62000.00	full_time	2026-07-05 05:03:53.520807
11	Сергей Волков	2005	M	Воронеж	Воронежская	0.00	student	2026-07-05 05:03:53.520807
\.


--
-- Data for Name: digital_activity; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.digital_activity (client_id, login_count_30d, last_login, device_type, has_app, sms_enabled) FROM stdin;
1	15	2026-06-28 00:00:00	mobile	t	t
2	8	2026-06-25 00:00:00	desktop	t	f
3	2	2026-06-20 00:00:00	tablet	f	t
4	0	\N	\N	f	f
5	5	2026-06-18 00:00:00	mobile	t	t
11	10	2026-06-29 00:00:00	mobile	t	t
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employees (id, emp_name, department, hire_date, experience_years) FROM stdin;
1	Елена Морозова	scoring	2020-01-10	7
2	Денис Кузнецов	scoring	2022-03-15	2
3	Анна Петрова	scoring	2023-06-01	1
4	Иван Соколов	call_center	2021-11-05	3
\.


--
-- Data for Name: external_income_data; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.external_income_data (client_id, source, reported_income, verification_status, verified_at) FROM stdin;
1	tax	78000.00	verified	2026-05-12 00:00:00
2	bank_statement	72000.00	partial	2026-05-13 00:00:00
3	self_reported	65000.00	unverified	\N
4	tax	71000.00	verified	2026-05-10 00:00:00
1	self_reported	90000.00	unverified	\N
\.


--
-- Data for Name: loan_applications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.loan_applications (id, client_id, loan_amount, loan_term_months, application_date, status, scoring_risk_level, scoring_reason, score_model_version) FROM stdin;
1	1	500000.00	60	2026-06-10 00:00:00	approved	low	good history	v2.1
2	2	300000.00	36	2026-06-11 00:00:00	approved	medium	stable income	v2.1
3	3	700000.00	84	2026-06-12 00:00:00	rejected	high	high debt ratio	v2.1
4	4	400000.00	48	2026-06-12 00:00:00	approved	low	verified income	v2.0
5	5	350000.00	36	2026-06-15 00:00:00	rejected	high	\N	v2.1
6	6	200000.00	24	2026-06-05 00:00:00	submitted	high	income mismatch	v2.1
7	7	250000.00	36	2026-06-06 00:00:00	submitted	high	income mismatch	v2.1
8	8	300000.00	48	2026-06-07 00:00:00	submitted	high	income mismatch	v2.1
9	9	180000.00	24	2026-06-16 00:00:00	rejected	medium	low digital activity	v2.1
10	10	600000.00	72	2026-06-18 00:00:00	approved	medium	high income	v2.1
11	11	450000.00	60	2026-06-20 00:00:00	approved	low	young student - low amount	v2.1
\.


--
-- Data for Name: marketing_campaigns; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.marketing_campaigns (id, campaign_name, channel, start_date, end_date, cost_usd) FROM stdin;
1	Лето с кредитом	social	2026-06-01	2026-06-30	15000.00
2	Молодежная ипотека	search	2026-06-05	2026-06-25	22000.00
3	Рефинансирование	email	2026-05-15	2026-06-15	8000.00
\.


--
-- Data for Name: repayment_monitoring; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.repayment_monitoring (id, application_id, expected_repayment_date, actual_repayment_date, repayment_status, days_late) FROM stdin;
1	1	2026-07-10	2026-07-10	on_time	0
2	2	2026-07-11	2026-07-15	delayed	4
3	4	2026-07-12	2026-07-30	delayed	18
4	10	2026-07-18	\N	defaulted	30
\.


--
-- Data for Name: scoring_reviews; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.scoring_reviews (id, application_id, employee_id, decision_timestamp, notes) FROM stdin;
1	1	1	2026-07-05 05:03:53.526099	Клиент проверен, всё ок
2	2	1	2026-07-05 05:03:53.526099	Соответствует профилю
3	3	2	2026-07-05 05:03:53.526099	\N
4	4	3	2026-07-05 05:03:53.526099	Принято в автоматическом режиме
5	5	2	2026-07-05 05:03:53.526099	\N
6	8	1	2026-07-05 05:03:53.526099	Повторный клиент
7	11	3	2026-07-05 05:03:53.526099	\N
\.


--
-- Name: application_status_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.application_status_log_id_seq', 6, true);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clients_id_seq', 11, true);


--
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employees_id_seq', 4, true);


--
-- Name: loan_applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.loan_applications_id_seq', 11, true);


--
-- Name: marketing_campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.marketing_campaigns_id_seq', 3, true);


--
-- Name: repayment_monitoring_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.repayment_monitoring_id_seq', 4, true);


--
-- Name: scoring_reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.scoring_reviews_id_seq', 7, true);


--
-- Name: application_status_log application_status_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_status_log
    ADD CONSTRAINT application_status_log_pkey PRIMARY KEY (id);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: external_income_data external_income_data_client_id_source_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.external_income_data
    ADD CONSTRAINT external_income_data_client_id_source_key UNIQUE (client_id, source);


--
-- Name: loan_applications loan_applications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan_applications
    ADD CONSTRAINT loan_applications_pkey PRIMARY KEY (id);


--
-- Name: marketing_campaigns marketing_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marketing_campaigns
    ADD CONSTRAINT marketing_campaigns_pkey PRIMARY KEY (id);


--
-- Name: repayment_monitoring repayment_monitoring_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repayment_monitoring
    ADD CONSTRAINT repayment_monitoring_pkey PRIMARY KEY (id);


--
-- Name: scoring_reviews scoring_reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scoring_reviews
    ADD CONSTRAINT scoring_reviews_pkey PRIMARY KEY (id);


--
-- Name: idx_app_status_app; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_app_status_app ON public.application_status_log USING btree (application_id);


--
-- Name: idx_applications_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_applications_date ON public.loan_applications USING btree (application_date);


--
-- Name: idx_clients_region; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_clients_region ON public.clients USING btree (region);


--
-- Name: idx_repayment_app; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_repayment_app ON public.repayment_monitoring USING btree (application_id);


--
-- Name: application_sources application_sources_application_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_sources
    ADD CONSTRAINT application_sources_application_id_fkey FOREIGN KEY (application_id) REFERENCES public.loan_applications(id);


--
-- Name: application_sources application_sources_campaign_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_sources
    ADD CONSTRAINT application_sources_campaign_id_fkey FOREIGN KEY (campaign_id) REFERENCES public.marketing_campaigns(id);


--
-- Name: application_status_log application_status_log_application_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_status_log
    ADD CONSTRAINT application_status_log_application_id_fkey FOREIGN KEY (application_id) REFERENCES public.loan_applications(id);


--
-- Name: application_status_log application_status_log_changed_by_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_status_log
    ADD CONSTRAINT application_status_log_changed_by_employee_id_fkey FOREIGN KEY (changed_by_employee_id) REFERENCES public.employees(id);


--
-- Name: digital_activity digital_activity_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.digital_activity
    ADD CONSTRAINT digital_activity_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: external_income_data external_income_data_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.external_income_data
    ADD CONSTRAINT external_income_data_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: loan_applications loan_applications_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.loan_applications
    ADD CONSTRAINT loan_applications_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: repayment_monitoring repayment_monitoring_application_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repayment_monitoring
    ADD CONSTRAINT repayment_monitoring_application_id_fkey FOREIGN KEY (application_id) REFERENCES public.loan_applications(id);


--
-- Name: scoring_reviews scoring_reviews_application_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scoring_reviews
    ADD CONSTRAINT scoring_reviews_application_id_fkey FOREIGN KEY (application_id) REFERENCES public.loan_applications(id);


--
-- Name: scoring_reviews scoring_reviews_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scoring_reviews
    ADD CONSTRAINT scoring_reviews_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id);


--
-- PostgreSQL database dump complete
--

\unrestrict KMsjr2PTo9p1swvqgQU9ZP0fs4KCMMDhTm40oAu3Q83te3Om3pVF18RtujMokjE

