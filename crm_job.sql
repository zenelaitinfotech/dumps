--
-- PostgreSQL database dump
--

\restrict SL1UjfYPSv9psA0q03nuGea6uhs3f63rsayJ8GtlOHc0Lwo6Rg6yYZq4qozlhUj

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: about; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.about (
    id integer NOT NULL,
    content text,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    heading text,
    description text,
    values_json json
);


ALTER TABLE public.about OWNER TO postgres;

--
-- Name: about_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.about_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.about_id_seq OWNER TO postgres;

--
-- Name: about_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.about_id_seq OWNED BY public.about.id;


--
-- Name: applications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.applications (
    id integer NOT NULL,
    job_id integer NOT NULL,
    candidate_id integer NOT NULL,
    cover_letter text,
    expected_salary character varying(50),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    resume_url character varying(255)
);


ALTER TABLE public.applications OWNER TO postgres;

--
-- Name: applications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.applications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.applications_id_seq OWNER TO postgres;

--
-- Name: applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.applications_id_seq OWNED BY public.applications.id;


--
-- Name: contact_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contact_info (
    id integer NOT NULL,
    email character varying(255),
    phone character varying(50),
    office_address text,
    off_address text
);


ALTER TABLE public.contact_info OWNER TO postgres;

--
-- Name: contact_info_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contact_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_info_id_seq OWNER TO postgres;

--
-- Name: contact_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contact_info_id_seq OWNED BY public.contact_info.id;


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    company character varying(255),
    location character varying(255),
    type character varying(50),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    phone character varying(20),
    location character varying(255),
    dob date,
    job_title character varying(255),
    experience character varying(255),
    skills text,
    resume_url character varying(255),
    role character varying(20),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['candidate'::character varying, 'admin'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: about id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.about ALTER COLUMN id SET DEFAULT nextval('public.about_id_seq'::regclass);


--
-- Name: applications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications ALTER COLUMN id SET DEFAULT nextval('public.applications_id_seq'::regclass);


--
-- Name: contact_info id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_info ALTER COLUMN id SET DEFAULT nextval('public.contact_info_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: about; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.about (id, content, updated_at, heading, description, values_json) FROM stdin;
1	CRM HR CONSULTANCY services is engaged...	2026-03-20 05:54:44	About CRM Job Shopee	The organization serves...	[{"desc":"To connect talented professionals..."}]
\.


--
-- Data for Name: applications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.applications (id, job_id, candidate_id, cover_letter, expected_salary, created_at, updated_at, resume_url) FROM stdin;
4	3	6		10000	2026-06-04 14:19:52.51795	2026-06-04 14:19:52.51795	http://localhost:5000/uploads/resumes/1780562992453-595781625.pdf
5	4	6		10000	2026-06-04 14:22:13.983649	2026-06-04 14:22:13.983649	http://localhost:5000/uploads/resumes/1780563133912-63910278.pdf
\.


--
-- Data for Name: contact_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contact_info (id, email, phone, office_address, off_address) FROM stdin;
1	Info@crmjobshopee.com	+91 8939750730	Door No. 71, Block no 151, Ezhil Nagar, Perumbakkam, Chennai, Tamil Nadu, India.	Survey No 153 Raja Gopalapuram, Cherivey, Tada Sricity, Sathyavedu TK, Thirupathy Dist, A P, India.
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, title, description, company, location, type, created_at, updated_at) FROM stdin;
3	java developer	A Java Developer designs, develops, and maintains high-performance Java-based applications, backend services, and web systems, collaborating on the full software development lifecycle (SDLC). They write secure, scalable code, troubleshoot bugs, and work ...	TCS	chennai	Full-time	2026-03-21 09:49:24	2026-03-21 09:49:24
4	sql developer	year 0-2\\ndegree -any	Qvite	chennai	Full-time	2026-03-26 12:03:52	2026-03-26 12:03:52
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, password, phone, location, dob, job_title, experience, skills, resume_url, role, created_at, updated_at) FROM stdin;
1	lisha	lishanagaraj53@gmail.com	$2b$10$h7RR4tNk8VWtC9xz0aayEukMigOzBaOIWWvXXzyP.L1miU/Ij5qnC	\N	\N	\N	\N	\N	\N	\N	candidate	2026-03-17 10:08:58	2026-03-17 10:08:58
2	admin	Admin@gmail.com	$2b$10$7vi8fic.eHGntgVjJWWso.u2k9wr3gecv4MOa8/abwlY.kZBTLnsG	\N	\N	\N	\N	\N	\N	\N	candidate	2026-03-18 16:17:30	2026-03-18 16:17:30
4	Admin User	admin@crmjob.com	$2a$10$.guq6uj3MxlgrS.ttqP6zOsN.2Uhnn/u3fXntOX2nQARYQsos2zIG	\N	\N	\N	\N	\N	\N	\N	admin	2026-03-18 16:49:24	2026-03-26 12:01:50
5	sfadfsa	sdfasdf@gmail.com	$2b$10$A4yJVzCWwPXRTKy87dqrRuuG5ElOVa8XY7UUWx5E2ZmS87o3tP.Mq	\N	\N	\N	\N	\N	\N	\N	candidate	2026-06-04 11:58:50.898056	2026-06-04 11:58:50.898056
7	Blizzen Creation's	blizzencreations@gmail.com	$2b$10$5zkLrXTKQFxL9B8RCeb0Pu0uUoPQ3UYFBMFP2qniMRg.WGd3Z/klC	09884264816	chennai	\N	\N	\N	\N	http://localhost:5000/uploads/resumes/1780558138342-144377536.pdf	candidate	2026-06-04 12:58:58.489314	2026-06-04 12:58:58.489314
6	asdfghjkl	asdfghjkl@gmail.com	$2b$10$CtUuurXhtnuGXXRSs0f6yupMGliiJKylm06AL1KEeULK7pkbY3Ufy	09884264816	chennai	\N	\N	\N	\N	http://localhost:5000/uploads/resumes/1780563133912-63910278.pdf	candidate	2026-06-04 12:02:37.459776	2026-06-04 12:02:37.459776
\.


--
-- Name: about_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.about_id_seq', 1, false);


--
-- Name: applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.applications_id_seq', 5, true);


--
-- Name: contact_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contact_info_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- Name: about about_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.about
    ADD CONSTRAINT about_pkey PRIMARY KEY (id);


--
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_pkey PRIMARY KEY (id);


--
-- Name: contact_info contact_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_info
    ADD CONSTRAINT contact_info_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: applications applications_candidate_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: applications applications_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.jobs(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict SL1UjfYPSv9psA0q03nuGea6uhs3f63rsayJ8GtlOHc0Lwo6Rg6yYZq4qozlhUj

