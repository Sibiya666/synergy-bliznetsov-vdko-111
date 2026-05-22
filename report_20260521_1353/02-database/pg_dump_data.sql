--
-- PostgreSQL database dump
--

\restrict QNbAyAEchWrAYdP3bNpx6XQGXIrnzXtdlpMXqDfWUhKU1MuZZGJWWTnQb3gaas9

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

--
-- Data for Name: applications; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.applications VALUES (1, 'Иванов И.И.', 'Замена паспорта РФ', 'in_progress', '2026-05-18 13:54:11.746648');
INSERT INTO public.applications VALUES (2, 'Петрова А.С.', 'СНИЛС', 'done', '2026-05-14 13:54:11.746648');
INSERT INTO public.applications VALUES (3, 'Сидоров О.М.', 'Регистрация ИП', 'new', '2026-05-20 13:54:11.746648');
INSERT INTO public.applications VALUES (4, 'Кузнецова М.П.', 'Загранпаспорт', 'in_progress', '2026-05-16 13:54:11.746648');
INSERT INTO public.applications VALUES (5, 'Новиков Д.А.', 'Справка о составе семьи', 'done', '2026-05-07 13:54:11.746648');
INSERT INTO public.applications VALUES (6, 'Иванов И.И.', 'Полис ОМС', 'new', '2026-05-21 13:54:11.746648');
INSERT INTO public.applications VALUES (7, 'Петрова А.С.', 'Запись на приём (МФЦ)', 'done', '2026-04-21 13:54:11.746648');


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.clients VALUES (1, 'Иванов Иван Иванович', 'ivanov@mfc.local', '2026-05-21');
INSERT INTO public.clients VALUES (2, 'Петрова Анна Сергеевна', 'petrova@mfc.local', '2026-05-21');
INSERT INTO public.clients VALUES (3, 'Сидоров Олег Михайлович', 'sidorov@mfc.local', '2026-05-21');
INSERT INTO public.clients VALUES (4, 'Кузнецова Мария Павловна', 'kuznetsova@mfc.local', '2026-05-21');
INSERT INTO public.clients VALUES (5, 'Новиков Денис Андреевич', 'novikov@mfc.local', '2026-05-21');


--
-- Name: applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.applications_id_seq', 7, true);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clients_id_seq', 5, true);


--
-- PostgreSQL database dump complete
--

\unrestrict QNbAyAEchWrAYdP3bNpx6XQGXIrnzXtdlpMXqDfWUhKU1MuZZGJWWTnQb3gaas9

