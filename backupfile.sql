--
-- PostgreSQL database dump
--

\restrict SFTCcBpT5RUXEhUsbgO7pd5MnDWMzcFmu5S0mp0bWGEaSL5X3n6ThrWtp4KX0c1

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

-- Started on 2026-04-14 14:07:21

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
-- TOC entry 221 (class 1259 OID 16426)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    emp_id integer NOT NULL,
    name character varying(50) NOT NULL,
    gender character varying(10),
    age integer,
    department character varying(50),
    salary numeric(10,2),
    join_date date,
    CONSTRAINT employees_age_check CHECK ((age > 18))
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16402)
-- Name: payment_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_info (
    payment_key character varying NOT NULL,
    coustomer_key character varying NOT NULL,
    time_key character varying NOT NULL,
    item_key character varying NOT NULL,
    store_key character varying NOT NULL,
    quantity integer DEFAULT 0,
    unit character varying NOT NULL,
    unit_price double precision DEFAULT 0,
    total_price double precision DEFAULT 0
);


ALTER TABLE public.payment_info OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16412)
-- Name: payment_info_dummy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_info_dummy (
    payment_key character varying,
    coustomer_key character varying,
    time_key character varying,
    item_key character varying,
    store_key character varying,
    quantity integer DEFAULT 0,
    unit character varying,
    unit_price double precision DEFAULT 0,
    total_price double precision DEFAULT 0
);


ALTER TABLE public.payment_info_dummy OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16395)
-- Name: studentdata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.studentdata (
    did integer NOT NULL,
    studentname character varying,
    ispass boolean,
    percent double precision
);


ALTER TABLE public.studentdata OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16388)
-- Name: userdata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.userdata (
    userid bigint NOT NULL,
    username character varying
);


ALTER TABLE public.userdata OWNER TO postgres;

--
-- TOC entry 4921 (class 0 OID 16426)
-- Dependencies: 221
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (emp_id, name, gender, age, department, salary, join_date) FROM stdin;
1	Amit Sharma	Male	25	IT	45000.00	2022-01-15
2	Priya Singh	Female	28	HR	40000.00	2021-03-10
3	Rahul Verma	Male	30	Finance	55000.00	2020-07-22
4	Sneha Patil	Female	26	IT	\N	2023-02-18
5	Karan Mehta	Male	32	Marketing	60000.00	\N
6	Neha Joshi	Female	\N	HR	42000.00	2022-06-25
7	Rohit Gupta	Male	29	\N	52000.00	2021-09-30
8	Pooja Desai	Female	31	Finance	\N	2020-12-12
9	Vikas Yadav	Male	35	Operations	62000.00	2018-08-19
10	Anjali Kulkarni	Female	24	Marketing	39000.00	\N
11	Suresh Nair	Male	\N	Operations	61000.00	2019-05-14
12	Meena Iyer	Female	29	IT	53000.00	2021-10-20
\.


--
-- TOC entry 4919 (class 0 OID 16402)
-- Dependencies: 219
-- Data for Name: payment_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_info (payment_key, coustomer_key, time_key, item_key, store_key, quantity, unit, unit_price, total_price) FROM stdin;
P026	C004510	T049189	I00177	S00307	1	ct	35	35
pk01	ck1	time_key1	item_key1	store_key1	0	k1	0	0
pk02	ck2	time_key2	item_key2	store_key2	0	k2	0	0
pk03	ck3	time_key3	item_key3	store_key3	0	k3	0	0
\.


--
-- TOC entry 4920 (class 0 OID 16412)
-- Dependencies: 220
-- Data for Name: payment_info_dummy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_info_dummy (payment_key, coustomer_key, time_key, item_key, store_key, quantity, unit, unit_price, total_price) FROM stdin;
\.


--
-- TOC entry 4918 (class 0 OID 16395)
-- Dependencies: 218
-- Data for Name: studentdata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.studentdata (did, studentname, ispass, percent) FROM stdin;
1	std1	t	8.65
2	std1	t	8.65
\.


--
-- TOC entry 4917 (class 0 OID 16388)
-- Dependencies: 217
-- Data for Name: userdata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.userdata (userid, username) FROM stdin;
1	user1
\.


--
-- TOC entry 4771 (class 2606 OID 16431)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (emp_id);


--
-- TOC entry 4769 (class 2606 OID 16411)
-- Name: payment_info payment_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_info
    ADD CONSTRAINT payment_info_pkey PRIMARY KEY (payment_key);


--
-- TOC entry 4767 (class 2606 OID 16401)
-- Name: studentdata studentdata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studentdata
    ADD CONSTRAINT studentdata_pkey PRIMARY KEY (did);


--
-- TOC entry 4765 (class 2606 OID 16394)
-- Name: userdata userdata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userdata
    ADD CONSTRAINT userdata_pkey PRIMARY KEY (userid);


-- Completed on 2026-04-14 14:07:21

--
-- PostgreSQL database dump complete
--

\unrestrict SFTCcBpT5RUXEhUsbgO7pd5MnDWMzcFmu5S0mp0bWGEaSL5X3n6ThrWtp4KX0c1

