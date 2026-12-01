--
-- PostgreSQL database dump
--

\restrict nwespRFyx3AUnQZwsgfjhfmSN3TzfqSvuk2LAVKBC0Hbn5ulEvOxwCPpOuDYJ3e

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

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
-- Name: exhibits; Type: TABLE; Schema: public; Owner: museum_user
--

CREATE TABLE public.exhibits (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    category character varying(100) NOT NULL,
    description text,
    condition character varying(50) NOT NULL,
    hall character varying(100) NOT NULL,
    inventory_number character varying(50) NOT NULL
);


ALTER TABLE public.exhibits OWNER TO museum_user;

--
-- Name: exhibits_id_seq; Type: SEQUENCE; Schema: public; Owner: museum_user
--

CREATE SEQUENCE public.exhibits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.exhibits_id_seq OWNER TO museum_user;

--
-- Name: exhibits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: museum_user
--

ALTER SEQUENCE public.exhibits_id_seq OWNED BY public.exhibits.id;


--
-- Name: exhibits id; Type: DEFAULT; Schema: public; Owner: museum_user
--

ALTER TABLE ONLY public.exhibits ALTER COLUMN id SET DEFAULT nextval('public.exhibits_id_seq'::regclass);


--
-- Data for Name: exhibits; Type: TABLE DATA; Schema: public; Owner: museum_user
--

COPY public.exhibits (id, name, category, description, condition, hall, inventory_number) FROM stdin;
1	Көне кітап	Қолжазба	Тарихи кітап	Жақсы	1-зал	MUS-001
\.


--
-- Name: exhibits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: museum_user
--

SELECT pg_catalog.setval('public.exhibits_id_seq', 2, true);


--
-- Name: exhibits exhibits_inventory_number_key; Type: CONSTRAINT; Schema: public; Owner: museum_user
--

ALTER TABLE ONLY public.exhibits
    ADD CONSTRAINT exhibits_inventory_number_key UNIQUE (inventory_number);


--
-- Name: exhibits exhibits_pkey; Type: CONSTRAINT; Schema: public; Owner: museum_user
--

ALTER TABLE ONLY public.exhibits
    ADD CONSTRAINT exhibits_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict nwespRFyx3AUnQZwsgfjhfmSN3TzfqSvuk2LAVKBC0Hbn5ulEvOxwCPpOuDYJ3e

