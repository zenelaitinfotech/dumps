--
-- PostgreSQL database dump
--

\restrict yuUkx6cAGMDRhn4wzi0TLTTS1UamP4Y49N0Wddf8fFBNPFejvXoYl3yG7COCUFl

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
-- Name: about_founder; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.about_founder (
    id bigint NOT NULL,
    content character varying(5000),
    founder_name character varying(255),
    founder_role character varying(255),
    image_url character varying(255),
    subtitle character varying(255),
    title character varying(255)
);


ALTER TABLE public.about_founder OWNER TO postgres;

--
-- Name: about_founder_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.about_founder_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.about_founder_id_seq OWNER TO postgres;

--
-- Name: about_founder_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.about_founder_id_seq OWNED BY public.about_founder.id;


--
-- Name: benefit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.benefit (
    id bigint NOT NULL,
    benefit_text character varying(255)
);


ALTER TABLE public.benefit OWNER TO postgres;

--
-- Name: benefit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.benefit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.benefit_id_seq OWNER TO postgres;

--
-- Name: benefit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.benefit_id_seq OWNED BY public.benefit.id;


--
-- Name: company_value; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.company_value (
    id bigint NOT NULL,
    description character varying(255),
    title character varying(255)
);


ALTER TABLE public.company_value OWNER TO postgres;

--
-- Name: company_value_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.company_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.company_value_id_seq OWNER TO postgres;

--
-- Name: company_value_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.company_value_id_seq OWNED BY public.company_value.id;


--
-- Name: contact_inquiry; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contact_inquiry (
    id bigint NOT NULL,
    submitted_at timestamp(6) without time zone,
    company character varying(255),
    email character varying(255),
    message character varying(255),
    name character varying(255),
    phone character varying(255),
    type character varying(255)
);


ALTER TABLE public.contact_inquiry OWNER TO postgres;

--
-- Name: contact_inquiry_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contact_inquiry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_inquiry_id_seq OWNER TO postgres;

--
-- Name: contact_inquiry_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contact_inquiry_id_seq OWNED BY public.contact_inquiry.id;


--
-- Name: esg_pillar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.esg_pillar (
    id bigint NOT NULL,
    color character varying(255),
    icon character varying(255),
    title character varying(255)
);


ALTER TABLE public.esg_pillar OWNER TO postgres;

--
-- Name: esg_pillar_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.esg_pillar_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.esg_pillar_id_seq OWNER TO postgres;

--
-- Name: esg_pillar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.esg_pillar_id_seq OWNED BY public.esg_pillar.id;


--
-- Name: esg_pillar_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.esg_pillar_items (
    esg_pillar_id bigint NOT NULL,
    items character varying(255)
);


ALTER TABLE public.esg_pillar_items OWNER TO postgres;

--
-- Name: expertise; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.expertise (
    id bigint NOT NULL,
    name character varying(255),
    description text,
    image_url character varying(255)
);


ALTER TABLE public.expertise OWNER TO postgres;

--
-- Name: expertise_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.expertise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.expertise_id_seq OWNER TO postgres;

--
-- Name: expertise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.expertise_id_seq OWNED BY public.expertise.id;


--
-- Name: insight; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insight (
    id bigint NOT NULL,
    summary character varying(2000),
    content character varying(10000),
    category character varying(255),
    date character varying(255),
    image_url character varying(255),
    title character varying(255)
);


ALTER TABLE public.insight OWNER TO postgres;

--
-- Name: insight_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.insight_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.insight_id_seq OWNER TO postgres;

--
-- Name: insight_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.insight_id_seq OWNED BY public.insight.id;


--
-- Name: job_opportunity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_opportunity (
    id bigint NOT NULL,
    description character varying(255),
    icon character varying(255),
    title character varying(255)
);


ALTER TABLE public.job_opportunity OWNER TO postgres;

--
-- Name: job_opportunity_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.job_opportunity_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.job_opportunity_id_seq OWNER TO postgres;

--
-- Name: job_opportunity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.job_opportunity_id_seq OWNED BY public.job_opportunity.id;


--
-- Name: leadership_member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.leadership_member (
    id bigint NOT NULL,
    initials character varying(255),
    name character varying(255),
    role character varying(255)
);


ALTER TABLE public.leadership_member OWNER TO postgres;

--
-- Name: leadership_member_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.leadership_member_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.leadership_member_id_seq OWNER TO postgres;

--
-- Name: leadership_member_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.leadership_member_id_seq OWNED BY public.leadership_member.id;


--
-- Name: project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project (
    progress integer NOT NULL,
    id bigint NOT NULL,
    category character varying(255),
    completion_date character varying(255),
    description character varying(255),
    image character varying(255),
    location character varying(255),
    status character varying(255),
    title character varying(255)
);


ALTER TABLE public.project OWNER TO postgres;

--
-- Name: project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.project_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.project_id_seq OWNER TO postgres;

--
-- Name: project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.project_id_seq OWNED BY public.project.id;


--
-- Name: services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.services (
    id bigint NOT NULL,
    desc_text text,
    img character varying(255),
    title character varying(255)
);


ALTER TABLE public.services OWNER TO postgres;

--
-- Name: services_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.services_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.services_id_seq OWNER TO postgres;

--
-- Name: services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.services_id_seq OWNED BY public.services.id;


--
-- Name: team_division; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_division (
    id bigint NOT NULL,
    description character varying(2000),
    image_url character varying(255),
    title character varying(255)
);


ALTER TABLE public.team_division OWNER TO postgres;

--
-- Name: team_division_bullets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_division_bullets (
    team_division_id bigint NOT NULL,
    bullets character varying(255)
);


ALTER TABLE public.team_division_bullets OWNER TO postgres;

--
-- Name: team_division_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.team_division_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.team_division_id_seq OWNER TO postgres;

--
-- Name: team_division_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.team_division_id_seq OWNED BY public.team_division.id;


--
-- Name: vlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vlog (
    id bigint NOT NULL,
    description character varying(1000),
    category character varying(255),
    date character varying(255),
    drive_url character varying(255),
    thumbnail_url character varying(255),
    title character varying(255),
    video_url character varying(255)
);


ALTER TABLE public.vlog OWNER TO postgres;

--
-- Name: vlog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vlog_id_seq OWNER TO postgres;

--
-- Name: vlog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vlog_id_seq OWNED BY public.vlog.id;


--
-- Name: about_founder id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.about_founder ALTER COLUMN id SET DEFAULT nextval('public.about_founder_id_seq'::regclass);


--
-- Name: benefit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.benefit ALTER COLUMN id SET DEFAULT nextval('public.benefit_id_seq'::regclass);


--
-- Name: company_value id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company_value ALTER COLUMN id SET DEFAULT nextval('public.company_value_id_seq'::regclass);


--
-- Name: contact_inquiry id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_inquiry ALTER COLUMN id SET DEFAULT nextval('public.contact_inquiry_id_seq'::regclass);


--
-- Name: esg_pillar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.esg_pillar ALTER COLUMN id SET DEFAULT nextval('public.esg_pillar_id_seq'::regclass);


--
-- Name: expertise id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.expertise ALTER COLUMN id SET DEFAULT nextval('public.expertise_id_seq'::regclass);


--
-- Name: insight id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insight ALTER COLUMN id SET DEFAULT nextval('public.insight_id_seq'::regclass);


--
-- Name: job_opportunity id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_opportunity ALTER COLUMN id SET DEFAULT nextval('public.job_opportunity_id_seq'::regclass);


--
-- Name: leadership_member id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leadership_member ALTER COLUMN id SET DEFAULT nextval('public.leadership_member_id_seq'::regclass);


--
-- Name: project id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project ALTER COLUMN id SET DEFAULT nextval('public.project_id_seq'::regclass);


--
-- Name: services id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services ALTER COLUMN id SET DEFAULT nextval('public.services_id_seq'::regclass);


--
-- Name: team_division id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_division ALTER COLUMN id SET DEFAULT nextval('public.team_division_id_seq'::regclass);


--
-- Name: vlog id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vlog ALTER COLUMN id SET DEFAULT nextval('public.vlog_id_seq'::regclass);


--
-- Data for Name: about_founder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.about_founder (id, content, founder_name, founder_role, image_url, subtitle, title) FROM stdin;
1	Anu Building Constructions, established in 2015, has grown to become Coimbatore's and South India's trusted premier builder of dream homes, luxury villas, apartment complexes, and high-quality commercial structures. Under the dynamic leadership of our founder, we have successfully handed over more than 100 projects. Our commitment to excellence, transparent pricing, premium certified materials, and on-time delivery form the foundation of our long-term client relationships. We continue to innovate with sustainable building designs and advanced prefabricated office systems.	Rajini	Founder & Managing Director	/uploads/960ff1c9-6043-4eea-a576-3ac702c7b0f2.png	Meet Our Founder & Managing Director	About Anu Building Constructions
\.


--
-- Data for Name: benefit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.benefit (id, benefit_text) FROM stdin;
1	Competitive salary and performance bonus programs
2	Comprehensive health, dental and vision insurance
3	401(k) retirement plan with company match
4	Professional development and continuing education
5	Tuition reimbursement for approved programs
6	Paid family and parental leave
\.


--
-- Data for Name: company_value; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.company_value (id, description, title) FROM stdin;
1	We build on trust — every promise made is a promise kept, from foundation to finish.	Integrity
2	Leveraging cutting-edge construction technology to deliver superior results faster.	Innovation
3	Partnering closely with clients, architects, and communities to create lasting value.	Collaboration
4	Committed to green building practices and a net-zero future for every project we undertake.	Sustainability
\.


--
-- Data for Name: contact_inquiry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contact_inquiry (id, submitted_at, company, email, message, name, phone, type) FROM stdin;
\.


--
-- Data for Name: esg_pillar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.esg_pillar (id, color, icon, title) FROM stdin;
1	#16A34A	https://kids.earth.org/wp-content/uploads/2023/07/Untitled-683-%C3%97-1024px-1024-%C3%97-683px-88.jpg	Environmental
2	#1D4ED8	https://cdn.prod.website-files.com/65ca7dab8cd9a1af29ec6f0f/66fab6cf7222b3ff7cd9c176_ConstructionSafetyCulture.webp	Social
3	#7C3AED	https://globallawexperts.com/wp-content/uploads/2026/04/construction-law-changes-Germany-2026-Construction-law-changes-Germany-2026-Global-Law-Experts-30-26-2026.webp	Governance
\.


--
-- Data for Name: esg_pillar_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.esg_pillar_items (esg_pillar_id, items) FROM stdin;
1	Reduce construction material waste across all sites
1	Promote responsible disposal and recycling practices
1	Use energy-efficient equipment whenever possible
1	Source quality materials from trusted local suppliers
1	Encourage eco-friendly and sustainable construction methods
2	Maintain strong workplace safety standards
2	Provide skill development and training for workers
2	Support local employment opportunities
2	Ensure fair and respectful treatment of all employees
2	Build long-term relationships with clients and communities
3	Maintain transparent project communication
3	Follow ethical business and procurement practices
3	Ensure compliance with construction laws and regulations
3	Promote accountability across all project teams
3	Focus on quality, integrity, and customer trust
\.


--
-- Data for Name: expertise; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.expertise (id, name, description, image_url) FROM stdin;
7	Foundation & Structural Engineering	High-stability pile and raft foundation designs calculated by our expert structural engineers. We ensure absolute soil-bearing load compliance and earthquake-resistant sub-structures for long-lasting stability.	https://images.unsplash.com/photo-1541888946425-d81bb19240f5?w=600&q=80
8	RCC Frame Construction	High-grade concrete pouring and custom steel reinforcement layouts for pillars, beams, and slabs. We perform rigorous slump tests and curing checks to achieve maximum load-bearing capabilities.	https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=600&q=80
9	Brick & Block Masonry	Precise wall layout alignments utilizing premium thermal-insulated AAC blocks and fly-ash bricks. Our masonry ensures exceptional heat protection, acoustic insulation, and crack-free surfaces.	https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=600&q=80
10	Roofing & Waterproofing	Multi-layered water barrier applications, terrace sloping design, and crystalline waterproofing compounds. Defends your building against severe monsoon rains and structural dampness.	https://images.unsplash.com/photo-1613977257363-707ba9348227?w=600&q=80
11	Plumbing & Sanitary Works	Corrosion-free UPVC and CPVC piping installation, sewage management systems, pressure testing, and premium sanitary fixture layouts designed for leak-proof daily operation.	https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=600&q=80
12	Electrical & Wiring	Fire-retardant copper wiring, centralized distribution boards, solar inverter integration, and smart home automation path planning meeting high safety standards.	https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=600&q=80
\.


--
-- Data for Name: insight; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insight (id, summary, content, category, date, image_url, title) FROM stdin;
1	Anu Building Constructions has officially launched its flagship residential township project on Avinashi Road in Saravanampatti, Coimbatore.	Anu Building Constructions has officially commenced work on its largest residential township project to date — a 100-home gated community in Saravanampatti. Spanning across 15 acres, the gated community is planned to feature 100 modern solar-ready smart houses, comprehensive underground electrical cabling systems, broad blacktop roads, integrated organic waste disposal systems, multi-tier security, and standard groundwater recharging infrastructure. Ground excavation has completed and structural engineering is currently in progress.	Project Launch	May 20, 2026	https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800&q=80	Anu Building Constructions Breaks Ground on 100-Home Township in Coimbatore
2	Our engineering division has announced a strategic shift towards automated 3D concrete printing for individual residential homes.	Our engineering division has announced a strategic shift towards 3D concrete printing technologies for selected individual house projects in Coimbatore. By utilizing automated mortar layering machines, we expect to shrink wall construction timelines by up to 60%, drastically lower concrete waste, and achieve absolute structural precision in circular architecture. Field testing was completed and full-scale roll-outs will launch in late 2026.	Innovation	May 10, 2026	https://images.unsplash.com/photo-1581092921461-eab62e97a780?w=800&q=80	Embracing the Future: Adopting 3D Concrete Printing Tech for Housing
4	Beginning early June 2026, all our premium villa constructions will integrate eco-friendly solar infrastructure and EV charger provisions.	Beginning early June 2026, every single villa constructed by Anu Building Constructions will incorporate solar panel wiring, high-capacity EV charging provisions, and structured rainwater harvesting systems as a default standard inclusion. We aim to support net-zero carbon home configurations, allowing homeowners to generate up to 80% of their daily electrical power requirements onsite.	Sustainability	April 15, 2026	https://images.unsplash.com/photo-1509391366360-2e959784a276?w=800&q=80	All Upcoming Villa Projects to Feature Solar-Ready Design & EV Charging
5	Anu Foundation hands over 10 permanent concrete-panel homes to families near Mettupalayam.	Our humanitarian division, Anu Foundation, has completed the construction and handover of 10 fully concrete-walled permanent houses for families affected by severe floods near Mettupalayam. Built in a record time of 45 days using prefabricated precast panels, the houses are fully waterproofed and feature elevated structural foundations to prevent future rainwater inundations.	Community	April 02, 2026	https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?w=800&q=80	Relief Housing Project Completed for Flood-Affected Families
6	We have recorded a milestone zero major accidents across our active jobsites during the fiscal year 2025.	We have recorded an exemplary zero major accident record across all our residential construction projects in the fiscal year 2025. This safety milestone was achieved through the implementation of daily site safety supervisor checks, mandatory harness usage for height masonry works, strict field compliance checks, and regular hazard identification training workshops.	Safety	March 15, 2026	https://thumbs.dreamstime.com/b/construction-workers-building-site-delhi-india-june-engaged-reinforcing-steel-framework-under-preparing-concrete-slab-397961975.jpg	Zero-Accident Safety Milestone Reached Across All Active Projects
3	We are proud to receive the prestigious Best Residential Builder award at the 2026 Construction Excellence Awards.	Anu Building Constructions was honored with the prestigious 'Best Residential Builder — South India' trophy at the 2026 Construction Excellence Awards held in Chennai. The jury recognized our commitment to delivering 250+ homes on-time with zero structural defect reports, our rigorous use of ISI-certified cement/steel, and our exemplary safety records across all individual housing and villa projects.	Award	March 28, 2026	/uploads/fe3cfb49-06f4-40c9-88f4-b5ad269cd411.png	Anu Building Constructions Crowned 'Best Residential Builder'
\.


--
-- Data for Name: job_opportunity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_opportunity (id, description, icon, title) FROM stdin;
1	Launch your construction career with one of the industry's most respected firms. We welcome motivated graduates and interns.	🎓	Students & Entry Level
2	Bring your expertise to projects that shape skylines and communities across the country and around the world.	💼	Experienced Professionals
3	Join our self-perform crews and work on the most complex, technically demanding projects in the construction industry.	🔧	Skilled Trade
4	We value the leadership, discipline, technical skills, and mission focus that military veterans bring to our teams.	🎖	Military Professionals
\.


--
-- Data for Name: leadership_member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.leadership_member (id, initials, name, role) FROM stdin;
1	KA	K. Annamalai Rajan	Chairman & Founder
2	PA	Priya Annamalai	Managing Director & CEO
3	SK	Suresh Kumar V.	Chief Operating Officer
4	DK	Deepa Krishnamurthy	Chief Financial Officer
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project (progress, id, category, completion_date, description, image, location, status, title) FROM stdin;
100	1	Luxury Villa	Oct 2025	A premium luxury villa construction incorporating architectural space planning, custom landscape design, private infinity swimming pool, Italian marble flooring, and centralized VRF air-conditioning systems.	/uploads/ecfc8581-5b90-4408-9274-ac93eac39c3b.png	Avinashi Road, Coimbatore	Completed	3BHK Luxury Villa with Pool — Mrs. Kavitha Residence
65	3	Apartment Complex	Dec 2027	A structural marvel consisting of 24 premium residential apartments built on a strong pile foundation with RCC framed superstructure. Features sewage treatment plant, grid-connected solar power for common lighting, and underground sump water tanks.	/uploads/f0fcd1d6-6c12-489d-a226-38ae95288247.jpeg	Saravanampatti, Coimbatore	In Progress	Sri Lakshmi Residency — 24-Unit Apartment Complex
100	2	Individual House	May 2025	An elegant contemporary residential duplex featuring double-height ceiling architectural design, custom teakwood doors, expansive floor-to-ceiling glass fenestration, premium modular kitchen layout, and smart home automation controls.	/uploads/847dba53-44c1-4c36-8603-3a719d2b9bc9.jpeg	RS Puram, Coimbatore	Completed	4BHK Contemporary Home — Mr. Rajesh Kumar Family
\.


--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.services (id, desc_text, img, title) FROM stdin;
3	Complete apartment complex construction for developers and real estate firms with full regulatory compliance and project scheduling.	/uploads/48c16f56-7990-4d34-863f-d997fb73e4bc.png	Apartment & Multi-Storey Buildings
4	Transform your existing home or commercial space with modern facades, structural load retrofitting, and customized remodeling.	/uploads/42da86b6-a68f-4c2b-a26d-926a57333504.png	Renovation & Remodeling
1	We design and build customized individual houses from ground up handling soil testing, foundation, structure, finishing, and utilities.	/uploads/26f3fa77-b629-4746-ae06-6c38ce6a66fb.jpg	Individual House Construction
2	Premium villa construction with exquisite architecture, superior materials, landscaped gardens, private pools and smart home automation.	/uploads/ca9f7b59-5c4e-4989-994d-204317604a9a.png	Luxury Villa Construction
\.


--
-- Data for Name: team_division; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_division (id, description, image_url, title) FROM stdin;
2	Our creative design team is passionate about crafting innovative and functional spaces. Collaborating closely with clients, they develop designs that reflect your vision and brand identity, while meticulously considering aesthetics, functionality, and sustainability.	https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBz_RkSjCZQneMgkERELRCOm-LBx1234ywZA&s	Design & Innovation
3	At the heart of every successful project is a team that ensures flawless coordination, timely delivery, and uncompromising quality — meet our Project Management Committee.\n\nThis core unit acts as the backbone of our operations, seamlessly bridging the gap between design vision and on-ground execution. Whether it’s managing tight timelines, aligning cross-functional teams, or navigating on-site challenges, our committee ensures that every project is delivered with precision, professionalism, and purpose.\n\nWith a sharp focus on project milestones, quality control, and client communication, they are the driving force that turns complex ideas into tangible realities — on time, every time.	/uploads/3bc02d8d-8574-416c-b025-c0300ef2cc9c.png	Project Management Consultancy
1	Our proactive Sales & Business Development team is dedicated to fully understanding your unique needs and delivering tailored solutions. They work closely with you to assess your requirements, recommend the most suitable options, and guide you through each step of the sales journey.	/uploads/af8a4d2a-ce45-4468-8159-db35a19dabe3.png	Sales & Business Management
\.


--
-- Data for Name: team_division_bullets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_division_bullets (team_division_id, bullets) FROM stdin;
2	Architectural & Interior Design
2	Space Planning & Layout
2	Material Selection & Specification
2	3D Visualisation & Rendering
1	Client Relationship Management
1	Market Research & Analysis
1	Sales Prospecting & Qualification
1	Negotiation & Contract Management
\.


--
-- Data for Name: vlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vlog (id, description, category, date, drive_url, thumbnail_url, title, video_url) FROM stdin;
1	Watch the complete journey of a premium 3BHK luxury villa from foundation to final handover in this stunning construction time-lapse. See the transformation from bare land to a finished luxury home.	Construction	May 28, 2026	https://drive.google.com/file/d/1rpW5I1gdVNeN9wEp_Gd_f7GrFzH9Tvjm/view?usp=drive_link	/uploads/6a374d99-5523-4bba-9f69-d67a8b94d224.png	3BHK Luxury Villa — Full Construction Time-Lapse	
3	See how our 3D visualization team transforms a simple floor plan into a hyper-realistic rendered walkthrough that helps clients visualize their dream home before construction begins.	3D Visualization	April 30, 2026	https://drive.google.com/file/d/1r_v8JiZoL9Hx5pvV0dOVHX4fB_KZNIUB/view?usp=drive_link	/uploads/b12fc6a8-f948-4e90-a6da-10d6d32df751.png	3D Visualization Process — From Concept to Render	
2	A complete walkthrough of our latest interior design project — a modern apartment featuring custom modular kitchen, false ceiling LED designs, and imported marble flooring.	Interior Design	May 15, 2026	https://drive.google.com/file/d/1gUwtJ7nVoJfecEhaN68IRt9M_Wy9JqLc/view?usp=drive_link	/uploads/3f749b86-ba9d-46ed-866a-160d493f02c8.png	Interior Design Reveal — Modern Apartment Fit-Out	
\.


--
-- Name: about_founder_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.about_founder_id_seq', 1, true);


--
-- Name: benefit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.benefit_id_seq', 6, true);


--
-- Name: company_value_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.company_value_id_seq', 4, true);


--
-- Name: contact_inquiry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contact_inquiry_id_seq', 1, false);


--
-- Name: esg_pillar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.esg_pillar_id_seq', 3, true);


--
-- Name: expertise_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.expertise_id_seq', 12, true);


--
-- Name: insight_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insight_id_seq', 6, true);


--
-- Name: job_opportunity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.job_opportunity_id_seq', 4, true);


--
-- Name: leadership_member_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.leadership_member_id_seq', 4, true);


--
-- Name: project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.project_id_seq', 3, true);


--
-- Name: services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.services_id_seq', 4, true);


--
-- Name: team_division_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_division_id_seq', 3, true);


--
-- Name: vlog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vlog_id_seq', 3, true);


--
-- Name: about_founder about_founder_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.about_founder
    ADD CONSTRAINT about_founder_pkey PRIMARY KEY (id);


--
-- Name: benefit benefit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.benefit
    ADD CONSTRAINT benefit_pkey PRIMARY KEY (id);


--
-- Name: company_value company_value_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company_value
    ADD CONSTRAINT company_value_pkey PRIMARY KEY (id);


--
-- Name: contact_inquiry contact_inquiry_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_inquiry
    ADD CONSTRAINT contact_inquiry_pkey PRIMARY KEY (id);


--
-- Name: esg_pillar esg_pillar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.esg_pillar
    ADD CONSTRAINT esg_pillar_pkey PRIMARY KEY (id);


--
-- Name: expertise expertise_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.expertise
    ADD CONSTRAINT expertise_pkey PRIMARY KEY (id);


--
-- Name: insight insight_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insight
    ADD CONSTRAINT insight_pkey PRIMARY KEY (id);


--
-- Name: job_opportunity job_opportunity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_opportunity
    ADD CONSTRAINT job_opportunity_pkey PRIMARY KEY (id);


--
-- Name: leadership_member leadership_member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leadership_member
    ADD CONSTRAINT leadership_member_pkey PRIMARY KEY (id);


--
-- Name: project project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT project_pkey PRIMARY KEY (id);


--
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (id);


--
-- Name: team_division team_division_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_division
    ADD CONSTRAINT team_division_pkey PRIMARY KEY (id);


--
-- Name: vlog vlog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vlog
    ADD CONSTRAINT vlog_pkey PRIMARY KEY (id);


--
-- Name: esg_pillar_items fkcdpa8w2xjocol9nxbufpjilcd; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.esg_pillar_items
    ADD CONSTRAINT fkcdpa8w2xjocol9nxbufpjilcd FOREIGN KEY (esg_pillar_id) REFERENCES public.esg_pillar(id);


--
-- Name: team_division_bullets fki3jeu1pm4w38g7jqkrhca1vot; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_division_bullets
    ADD CONSTRAINT fki3jeu1pm4w38g7jqkrhca1vot FOREIGN KEY (team_division_id) REFERENCES public.team_division(id);


--
-- PostgreSQL database dump complete
--

\unrestrict yuUkx6cAGMDRhn4wzi0TLTTS1UamP4Y49N0Wddf8fFBNPFejvXoYl3yG7COCUFl

