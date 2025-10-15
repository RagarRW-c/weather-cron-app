--
-- PostgreSQL database dump
--

\restrict c4mEC1GDa4xjCtux0rt6P6BNROk1saSF6iF9EGzu8lqCmRYiQqGp8sJWC5DV2Xv

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 15.14 (Debian 15.14-1.pgdg13+1)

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
-- Name: weather; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.weather (
    id integer NOT NULL,
    temperature real,
    windspeed real,
    "timestamp" timestamp without time zone
);


ALTER TABLE public.weather OWNER TO admin;

--
-- Name: weather_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.weather_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.weather_id_seq OWNER TO admin;

--
-- Name: weather_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.weather_id_seq OWNED BY public.weather.id;


--
-- Name: weather id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.weather ALTER COLUMN id SET DEFAULT nextval('public.weather_id_seq'::regclass);


--
-- Data for Name: weather; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.weather (id, temperature, windspeed, "timestamp") FROM stdin;
1	13.9	8.2	2025-10-15 12:31:24.834337
\.


--
-- Name: weather_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.weather_id_seq', 1, true);


--
-- Name: weather weather_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.weather
    ADD CONSTRAINT weather_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict c4mEC1GDa4xjCtux0rt6P6BNROk1saSF6iF9EGzu8lqCmRYiQqGp8sJWC5DV2Xv

