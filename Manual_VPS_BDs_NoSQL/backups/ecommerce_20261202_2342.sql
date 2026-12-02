--
-- PostgreSQL database dump
--

\restrict aaCNWEjAvKxkYJYxruojnVeocW4qfD5RpfL3wn2gzgWIOae4uwuyQmjnfAcvrXp

-- Dumped from database version 15.20 (Debian 15.20-1.pgdg13+1)
-- Dumped by pg_dump version 15.20 (Debian 15.20-1.pgdg13+1)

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

ALTER TABLE IF EXISTS ONLY public.tb_users DROP CONSTRAINT IF EXISTS tb_users_pkey;
ALTER TABLE IF EXISTS ONLY public.tb_products DROP CONSTRAINT IF EXISTS tb_products_pkey;
ALTER TABLE IF EXISTS ONLY public.tb_logs DROP CONSTRAINT IF EXISTS tb_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.tb_buyer_orders DROP CONSTRAINT IF EXISTS tb_buyer_orders_pkey;
ALTER TABLE IF EXISTS public.tb_users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.tb_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.tb_logs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.tb_buyer_orders ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.tb_users_id_seq;
DROP TABLE IF EXISTS public.tb_users;
DROP SEQUENCE IF EXISTS public.tb_products_id_seq;
DROP TABLE IF EXISTS public.tb_products;
DROP SEQUENCE IF EXISTS public.tb_logs_id_seq;
DROP TABLE IF EXISTS public.tb_logs;
DROP SEQUENCE IF EXISTS public.tb_buyer_orders_id_seq;
DROP TABLE IF EXISTS public.tb_buyer_orders;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tb_buyer_orders; Type: TABLE; Schema: public; Owner: admin_pg
--

CREATE TABLE public.tb_buyer_orders (
    id integer NOT NULL,
    seller_id integer NOT NULL,
    subtotal numeric(12,2) DEFAULT 0.00,
    fulfillment_status character varying(9) DEFAULT 'Pending'::character varying
);


ALTER TABLE public.tb_buyer_orders OWNER TO admin_pg;

--
-- Name: tb_buyer_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: admin_pg
--

CREATE SEQUENCE public.tb_buyer_orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_buyer_orders_id_seq OWNER TO admin_pg;

--
-- Name: tb_buyer_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin_pg
--

ALTER SEQUENCE public.tb_buyer_orders_id_seq OWNED BY public.tb_buyer_orders.id;


--
-- Name: tb_logs; Type: TABLE; Schema: public; Owner: admin_pg
--

CREATE TABLE public.tb_logs (
    id integer NOT NULL,
    table_name character varying(100) NOT NULL,
    operation character varying(6) NOT NULL,
    db_user character varying(80) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.tb_logs OWNER TO admin_pg;

--
-- Name: tb_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin_pg
--

CREATE SEQUENCE public.tb_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_logs_id_seq OWNER TO admin_pg;

--
-- Name: tb_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin_pg
--

ALTER SEQUENCE public.tb_logs_id_seq OWNED BY public.tb_logs.id;


--
-- Name: tb_products; Type: TABLE; Schema: public; Owner: admin_pg
--

CREATE TABLE public.tb_products (
    id integer NOT NULL,
    sku character varying(50) NOT NULL,
    name character varying(250) NOT NULL,
    current_price numeric(10,2) DEFAULT 0.00,
    current_stock integer DEFAULT 0
);


ALTER TABLE public.tb_products OWNER TO admin_pg;

--
-- Name: tb_products_id_seq; Type: SEQUENCE; Schema: public; Owner: admin_pg
--

CREATE SEQUENCE public.tb_products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_products_id_seq OWNER TO admin_pg;

--
-- Name: tb_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin_pg
--

ALTER SEQUENCE public.tb_products_id_seq OWNED BY public.tb_products.id;


--
-- Name: tb_users; Type: TABLE; Schema: public; Owner: admin_pg
--

CREATE TABLE public.tb_users (
    id integer NOT NULL,
    email character varying(100) NOT NULL,
    nick character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    status boolean DEFAULT true
);


ALTER TABLE public.tb_users OWNER TO admin_pg;

--
-- Name: tb_users_id_seq; Type: SEQUENCE; Schema: public; Owner: admin_pg
--

CREATE SEQUENCE public.tb_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_users_id_seq OWNER TO admin_pg;

--
-- Name: tb_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin_pg
--

ALTER SEQUENCE public.tb_users_id_seq OWNED BY public.tb_users.id;


--
-- Name: tb_buyer_orders id; Type: DEFAULT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_buyer_orders ALTER COLUMN id SET DEFAULT nextval('public.tb_buyer_orders_id_seq'::regclass);


--
-- Name: tb_logs id; Type: DEFAULT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_logs ALTER COLUMN id SET DEFAULT nextval('public.tb_logs_id_seq'::regclass);


--
-- Name: tb_products id; Type: DEFAULT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_products ALTER COLUMN id SET DEFAULT nextval('public.tb_products_id_seq'::regclass);


--
-- Name: tb_users id; Type: DEFAULT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_users ALTER COLUMN id SET DEFAULT nextval('public.tb_users_id_seq'::regclass);


--
-- Data for Name: tb_buyer_orders; Type: TABLE DATA; Schema: public; Owner: admin_pg
--

COPY public.tb_buyer_orders (id, seller_id, subtotal, fulfillment_status) FROM stdin;
1	1	899.00	Delivered
2	2	399.00	Sent
3	3	3500.00	Preparing
4	4	15999.00	Pending
5	5	6999.00	Delivered
6	6	4500.00	Sent
7	7	1899.00	Preparing
8	8	2999.00	Pending
9	9	199.00	Delivered
10	10	899.00	Canceled
\.


--
-- Data for Name: tb_logs; Type: TABLE DATA; Schema: public; Owner: admin_pg
--

COPY public.tb_logs (id, table_name, operation, db_user, description) FROM stdin;
1	tb_users	Create	admin	Usuario creado
2	tb_products	Create	admin	Producto creado
3	tb_buyer_orders	Create	admin	Orden creada
\.


--
-- Data for Name: tb_products; Type: TABLE DATA; Schema: public; Owner: admin_pg
--

COPY public.tb_products (id, sku, name, current_price, current_stock) FROM stdin;
1	PROD-001	Teclado Mecanico RGB	899.00	50
2	PROD-002	Mouse Inalambrico	399.00	100
3	PROD-003	Monitor 24 pulgadas	3500.00	20
4	PROD-004	Laptop HP Victus	15999.00	10
5	PROD-005	Audifonos Sony WH-1000XM5	6999.00	15
6	PROD-006	Silla Ergonomica	4500.00	8
7	PROD-007	Freidora de Aire	1899.00	25
8	PROD-008	Taladro DeWalt	2999.00	12
9	PROD-009	Bufanda Ejecutivo	199.00	200
10	PROD-010	Zapatos Formal	899.00	60
\.


--
-- Data for Name: tb_users; Type: TABLE DATA; Schema: public; Owner: admin_pg
--

COPY public.tb_users (id, email, nick, password, status) FROM stdin;
1	aylin@utxicotepec.edu.mx	Aylin	hash1	t
2	angel@utxicotepec.edu.mx	Angel	hash2	t
3	luis@utxicotepec.edu.mx	Luis	hash3	t
4	jonhy@utxicotepec.edu.mx	Jonhy	hash4	t
5	erick@utxicotepec.edu.mx	Erick	hash5	t
6	pablo@utxicotepec.edu.mx	Pablo	hash6	t
7	carlos@utxicotepec.edu.mx	Carlos	hash7	t
8	maria@utxicotepec.edu.mx	Maria	hash8	t
9	jose@utxicotepec.edu.mx	Jose	hash9	t
10	ana@utxicotepec.edu.mx	Ana	hash10	t
\.


--
-- Name: tb_buyer_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin_pg
--

SELECT pg_catalog.setval('public.tb_buyer_orders_id_seq', 10, true);


--
-- Name: tb_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin_pg
--

SELECT pg_catalog.setval('public.tb_logs_id_seq', 3, true);


--
-- Name: tb_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin_pg
--

SELECT pg_catalog.setval('public.tb_products_id_seq', 10, true);


--
-- Name: tb_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin_pg
--

SELECT pg_catalog.setval('public.tb_users_id_seq', 10, true);


--
-- Name: tb_buyer_orders tb_buyer_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_buyer_orders
    ADD CONSTRAINT tb_buyer_orders_pkey PRIMARY KEY (id);


--
-- Name: tb_logs tb_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_logs
    ADD CONSTRAINT tb_logs_pkey PRIMARY KEY (id);


--
-- Name: tb_products tb_products_pkey; Type: CONSTRAINT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_products
    ADD CONSTRAINT tb_products_pkey PRIMARY KEY (id);


--
-- Name: tb_users tb_users_pkey; Type: CONSTRAINT; Schema: public; Owner: admin_pg
--

ALTER TABLE ONLY public.tb_users
    ADD CONSTRAINT tb_users_pkey PRIMARY KEY (id);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO "marco.ramirez";


--
-- Name: TABLE tb_buyer_orders; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON TABLE public.tb_buyer_orders TO "marco.ramirez";


--
-- Name: SEQUENCE tb_buyer_orders_id_seq; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON SEQUENCE public.tb_buyer_orders_id_seq TO "marco.ramirez";


--
-- Name: TABLE tb_logs; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON TABLE public.tb_logs TO "marco.ramirez";


--
-- Name: SEQUENCE tb_logs_id_seq; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON SEQUENCE public.tb_logs_id_seq TO "marco.ramirez";


--
-- Name: TABLE tb_products; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON TABLE public.tb_products TO "marco.ramirez";


--
-- Name: SEQUENCE tb_products_id_seq; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON SEQUENCE public.tb_products_id_seq TO "marco.ramirez";


--
-- Name: TABLE tb_users; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON TABLE public.tb_users TO "marco.ramirez";


--
-- Name: SEQUENCE tb_users_id_seq; Type: ACL; Schema: public; Owner: admin_pg
--

GRANT ALL ON SEQUENCE public.tb_users_id_seq TO "marco.ramirez";


--
-- PostgreSQL database dump complete
--

\unrestrict aaCNWEjAvKxkYJYxruojnVeocW4qfD5RpfL3wn2gzgWIOae4uwuyQmjnfAcvrXp

