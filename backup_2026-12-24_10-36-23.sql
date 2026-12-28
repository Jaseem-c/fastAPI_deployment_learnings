--
-- PostgreSQL database dump
--

\restrict pK3KrtoBs2EfYBCzXQsq53ZvXdJaXVrhbWrkP1OVvGkvAUbOvVBfefahusGSY0t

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
-- Name: visits; Type: TABLE; Schema: public; Owner: appuser
--

CREATE TABLE public.visits (
    id integer NOT NULL,
    visitor character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.visits OWNER TO appuser;

--
-- Name: visits_id_seq; Type: SEQUENCE; Schema: public; Owner: appuser
--

CREATE SEQUENCE public.visits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.visits_id_seq OWNER TO appuser;

--
-- Name: visits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: appuser
--

ALTER SEQUENCE public.visits_id_seq OWNED BY public.visits.id;


--
-- Name: visits id; Type: DEFAULT; Schema: public; Owner: appuser
--

ALTER TABLE ONLY public.visits ALTER COLUMN id SET DEFAULT nextval('public.visits_id_seq'::regclass);


--
-- Data for Name: visits; Type: TABLE DATA; Schema: public; Owner: appuser
--

COPY public.visits (id, visitor, created_at) FROM stdin;
1	Jaseem	2026-12-23 09:04:35.997061+00
2	Persistence Test	2026-12-23 09:07:21.946739+00
3	Jaseem	2026-12-23 10:40:41.441567+00
\.


--
-- Name: visits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: appuser
--

SELECT pg_catalog.setval('public.visits_id_seq', 3, true);


--
-- Name: visits visits_pkey; Type: CONSTRAINT; Schema: public; Owner: appuser
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict pK3KrtoBs2EfYBCzXQsq53ZvXdJaXVrhbWrkP1OVvGkvAUbOvVBfefahusGSY0t

