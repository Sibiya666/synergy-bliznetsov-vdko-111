--
-- PostgreSQL database dump
--

\restrict esvOk0y0k24bGe6gPXzodVy2Rbefeow3BayOAxF0AvunTc8kbY3axUPJy18RuAf

-- Dumped from database version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.22 (Ubuntu 14.22-0ubuntu0.22.04.1)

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
-- Name: applications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.applications (
    id integer NOT NULL,
    applicant character varying(200) NOT NULL,
    service character varying(150) NOT NULL,
    status character varying(30) DEFAULT 'new'::character varying NOT NULL,
    accepted_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: applications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.applications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.applications_id_seq OWNED BY public.applications.id;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(120) NOT NULL,
    reg_date date DEFAULT CURRENT_DATE NOT NULL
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
-- Name: applications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications ALTER COLUMN id SET DEFAULT nextval('public.applications_id_seq'::regclass);


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Data for Name: applications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.applications (id, applicant, service, status, accepted_at) FROM stdin;
1	Иванов И.И.	Замена паспорта РФ	in_progress	2026-05-18 13:54:11.746648
2	Петрова А.С.	СНИЛС	done	2026-05-14 13:54:11.746648
3	Сидоров О.М.	Регистрация ИП	new	2026-05-20 13:54:11.746648
4	Кузнецова М.П.	Загранпаспорт	in_progress	2026-05-16 13:54:11.746648
5	Новиков Д.А.	Справка о составе семьи	done	2026-05-07 13:54:11.746648
6	Иванов И.И.	Полис ОМС	new	2026-05-21 13:54:11.746648
7	Петрова А.С.	Запись на приём (МФЦ)	done	2026-04-21 13:54:11.746648
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.clients (id, name, email, reg_date) FROM stdin;
1	Иванов Иван Иванович	ivanov@mfc.local	2026-05-21
2	Петрова Анна Сергеевна	petrova@mfc.local	2026-05-21
3	Сидоров Олег Михайлович	sidorov@mfc.local	2026-05-21
4	Кузнецова Мария Павловна	kuznetsova@mfc.local	2026-05-21
5	Новиков Денис Андреевич	novikov@mfc.local	2026-05-21
\.


--
-- Name: applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.applications_id_seq', 7, true);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clients_id_seq', 5, true);


--
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_pkey PRIMARY KEY (id);


--
-- Name: clients clients_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_email_key UNIQUE (email);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict esvOk0y0k24bGe6gPXzodVy2Rbefeow3BayOAxF0AvunTc8kbY3axUPJy18RuAf

