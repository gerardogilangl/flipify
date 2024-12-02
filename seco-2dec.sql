--
-- PostgreSQL database dump
--

-- Dumped from database version 14.14 (Homebrew)
-- Dumped by pg_dump version 14.14 (Homebrew)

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
-- Name: update_updated_at(); Type: FUNCTION; Schema: public; Owner: lutfi
--

CREATE FUNCTION public.update_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.updated_at = CURRENT_TIMESTAMP;  -- Set the updated_at field to current time
  RETURN NEW;  -- Return the updated row
END;
$$;


ALTER FUNCTION public.update_updated_at() OWNER TO lutfi;

--
-- Name: brand_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.brand_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.brand_id_seq OWNER TO lutfi;

--
-- Name: product_category_child_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.product_category_child_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_category_child_id_seq OWNER TO lutfi;

--
-- Name: product_category_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.product_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_category_id_seq OWNER TO lutfi;

--
-- Name: product_material_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.product_material_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_material_id_seq OWNER TO lutfi;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tb_brand; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_brand (
    name text NOT NULL,
    code text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE public.tb_brand OWNER TO lutfi;

--
-- Name: tb_delivery_address; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_delivery_address (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text,
    phone text,
    email text,
    city text,
    postal_code text,
    address text,
    notes text,
    user_id uuid,
    is_primary boolean,
    latitude text,
    longitude text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tb_delivery_address OWNER TO lutfi;

--
-- Name: tb_offering; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_offering (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    chat_id text NOT NULL,
    value integer NOT NULL,
    buyer_id uuid NOT NULL,
    status integer NOT NULL,
    product_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tb_offering OWNER TO lutfi;

--
-- Name: tb_order_items; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_order_items (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    order_id uuid NOT NULL,
    product_id uuid NOT NULL,
    quantity integer NOT NULL,
    price integer NOT NULL,
    subtotal integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.tb_order_items OWNER TO lutfi;

--
-- Name: tb_order_products; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_order_products (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    product_id uuid NOT NULL,
    order_shipping_id uuid NOT NULL,
    qty integer NOT NULL,
    price integer NOT NULL,
    total integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    order_id uuid
);


ALTER TABLE public.tb_order_products OWNER TO lutfi;

--
-- Name: tb_order_shipping; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_order_shipping (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    product_id uuid NOT NULL,
    order_id uuid,
    shipping_id uuid,
    from_address_id uuid NOT NULL,
    to_address_id uuid NOT NULL,
    status text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.tb_order_shipping OWNER TO lutfi;

--
-- Name: tb_orders; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_orders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    order_date timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    status text NOT NULL,
    subtotal numeric NOT NULL,
    payment_method text,
    address_id uuid NOT NULL,
    shipping_id uuid,
    delivery_type text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    product_id uuid,
    seller_id uuid NOT NULL
);


ALTER TABLE public.tb_orders OWNER TO lutfi;

--
-- Name: tb_product; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    price numeric(10,2) NOT NULL,
    width numeric(10,2),
    length numeric(10,2),
    height numeric(10,2),
    weight numeric(10,2),
    sku integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    user_id uuid,
    category_id uuid,
    condition_id uuid,
    brand_id uuid,
    material_id uuid
);


ALTER TABLE public.tb_product OWNER TO lutfi;

--
-- Name: tb_product_asset; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product_asset (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    asset text NOT NULL,
    product_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at time with time zone,
    deleted_at time with time zone
);


ALTER TABLE public.tb_product_asset OWNER TO lutfi;

--
-- Name: tb_product_category; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product_category (
    name text NOT NULL,
    code text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    id uuid DEFAULT gen_random_uuid()
);


ALTER TABLE public.tb_product_category OWNER TO lutfi;

--
-- Name: tb_product_category_child; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product_category_child (
    name text NOT NULL,
    code text NOT NULL,
    photo text,
    created_at time with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at time with time zone,
    deleted_at timestamp with time zone,
    category_id integer NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE public.tb_product_category_child OWNER TO lutfi;

--
-- Name: tb_product_condition; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product_condition (
    title text NOT NULL,
    code text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    id uuid DEFAULT gen_random_uuid()
);


ALTER TABLE public.tb_product_condition OWNER TO lutfi;

--
-- Name: tb_product_condition_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.tb_product_condition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_product_condition_id_seq OWNER TO lutfi;

--
-- Name: tb_product_material; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_product_material (
    name text NOT NULL,
    code text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE public.tb_product_material OWNER TO lutfi;

--
-- Name: tb_shipping_method; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_shipping_method (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    code text NOT NULL,
    image text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.tb_shipping_method OWNER TO lutfi;

--
-- Name: tb_user; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_user (
    username text NOT NULL,
    email text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    profile_picture text NOT NULL,
    is_verified boolean NOT NULL,
    password text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE public.tb_user OWNER TO lutfi;

--
-- Name: tb_user_id_seq; Type: SEQUENCE; Schema: public; Owner: lutfi
--

CREATE SEQUENCE public.tb_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tb_user_id_seq OWNER TO lutfi;

--
-- Name: tb_wishlist; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tb_wishlist (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    product_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tb_wishlist OWNER TO lutfi;

--
-- Data for Name: tb_brand; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_brand (name, code, created_at, updated_at, deleted_at, id) FROM stdin;
\.


--
-- Data for Name: tb_delivery_address; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_delivery_address (id, name, phone, email, city, postal_code, address, notes, user_id, is_primary, latitude, longitude, created_at, updated_at, deleted_at) FROM stdin;
fe1abc1b-5e92-416b-a1fb-7650fe06cb03	Rumah	088124723	lutfi@gmail.com	Bogor	\N	\N	notes	2e87eae7-eb26-4f7b-a74f-64501bcf9166	f			2024-11-21 17:05:30.348142+07	\N	\N
c2faa83d-4d81-4923-8d4d-8b5c6c601d4e	Rumah	088124723	lutfi@gmail.com	Bogor	\N	\N	notes	2e87eae7-eb26-4f7b-a74f-64501bcf9166	f			2024-11-21 17:09:12.654583+07	\N	\N
\.


--
-- Data for Name: tb_offering; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_offering (id, chat_id, value, buyer_id, status, product_id, created_at, updated_at, deleted_at) FROM stdin;
6c7c8278-6f13-4039-abfe-186e99855108		100	db37231a-ff21-4675-bc7e-6fafe2199aaf	0	fa531888-27ec-4c77-b12d-1d1a1796c7cd	2024-11-14 21:59:57.220461+07	\N	\N
b1e82419-185e-4b6e-b505-00157b048730	123	100	db37231a-ff21-4675-bc7e-6fafe2199aaf	3	fa531888-27ec-4c77-b12d-1d1a1796c7cd	2024-11-14 22:24:00.366475+07	2024-11-14 22:24:04.735985+07	\N
e9ec19d9-02d4-46d4-910b-a7bcfdc10587	12333	100	db37231a-ff21-4675-bc7e-6fafe2199aaf	0	fa531888-27ec-4c77-b12d-1d1a1796c7cd	2024-11-14 22:42:49.698231+07	\N	\N
76bd2e20-92a2-4bfd-8ed8-b90be8f04bef	9d7344de-e080-4a35-8c01-05c082685201:2e87eae7-eb26-4f7b-a74f-64501bcf9166:0e4273d7-f0d4-4934-b989-ef6fcb219100	18000	9d7344de-e080-4a35-8c01-05c082685201	2	0e4273d7-f0d4-4934-b989-ef6fcb219100	2024-11-14 22:31:53.279106+07	2024-11-14 23:13:20.449226+07	\N
cadd8944-4aa3-4b8c-93a0-99850d3a0938	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:e394c367-7b93-4a49-9fe1-fd1ae9ec83c6	9000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2	e394c367-7b93-4a49-9fe1-fd1ae9ec83c6	2024-11-15 09:31:10.868546+07	2024-11-15 09:33:55.528836+07	\N
896950d5-06de-418f-be21-d421fdc4c7e2	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:de6c95c6-8ad7-4e7b-b0c0-1c92182974b6	180000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2	de6c95c6-8ad7-4e7b-b0c0-1c92182974b6	2024-11-14 23:15:45.098799+07	2024-11-14 23:35:36.313273+07	\N
d1689ca3-dba2-4a67-ae7c-892af942c9fc	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:a1317297-e0c0-408b-bfcd-711cc2950bf8	1125000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	1	a1317297-e0c0-408b-bfcd-711cc2950bf8	2024-11-15 08:39:42.682603+07	2024-11-15 08:46:05.310449+07	\N
4fb2cf39-135f-4ffc-ad8d-5a67ad37b105	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:c950e488-650b-477e-8b59-3ef38a8ff981	18000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2	c950e488-650b-477e-8b59-3ef38a8ff981	2024-11-15 08:22:49.557287+07	2024-11-15 08:31:23.175863+07	\N
a637d08f-0deb-4d9c-8d98-4b38af421ad0	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:2480d7f6-31e9-4d4e-bbe4-32864a5ff43f	19000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	1	2480d7f6-31e9-4d4e-bbe4-32864a5ff43f	2024-11-15 08:48:51.086031+07	2024-11-15 08:49:24.242372+07	\N
cdb457c7-cfec-402d-b865-c43b0908ed85	2e87eae7-eb26-4f7b-a74f-64501bcf9166:9d7344de-e080-4a35-8c01-05c082685201:04a00983-a0f5-4f58-b715-b6805cff16c1	95000	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2	04a00983-a0f5-4f58-b715-b6805cff16c1	2024-11-15 08:53:31.233824+07	2024-11-15 08:57:19.325198+07	\N
\.


--
-- Data for Name: tb_order_items; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_order_items (id, order_id, product_id, quantity, price, subtotal, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: tb_order_products; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_order_products (id, product_id, order_shipping_id, qty, price, total, created_at, updated_at, order_id) FROM stdin;
\.


--
-- Data for Name: tb_order_shipping; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_order_shipping (id, product_id, order_id, shipping_id, from_address_id, to_address_id, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: tb_orders; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_orders (id, user_id, order_date, status, subtotal, payment_method, address_id, shipping_id, delivery_type, created_at, updated_at, product_id, seller_id) FROM stdin;
\.


--
-- Data for Name: tb_product; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product (id, title, description, price, width, length, height, weight, sku, created_at, updated_at, deleted_at, user_id, category_id, condition_id, brand_id, material_id) FROM stdin;
20ce6f1a-1bb6-48a6-921c-4d22e7956641	Sepatu kets	deskripsi sepatu kets	10.20	\N	\N	\N	\N	1	2024-11-14 16:27:30.754327+07	\N	\N	9a078ec7-43e6-4aa9-b8c4-62630bd820ab	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	00000000-0000-0000-0000-000000000000
22b96f52-f5c5-4ef6-9e49-925a883bce64	Bunga	Bunga deskripsi	10000.00	10.00	5.00	5.00	5.00	1	2024-11-14 18:11:37.292708+07	\N	\N	db37231a-ff21-4675-bc7e-6fafe2199aaf	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	00000000-0000-0000-0000-000000000000
0e4273d7-f0d4-4934-b989-ef6fcb219100	Air terjun	Air Terjun Deskripsi	20000.00	10.00	5.00	1.00	9.00	1	2024-11-14 18:20:35.094558+07	\N	\N	2e87eae7-eb26-4f7b-a74f-64501bcf9166	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	00000000-0000-0000-0000-000000000000
de6c95c6-8ad7-4e7b-b0c0-1c92182974b6	Barang Jendela	Jendela Deskripsi	200000.00	10.00	10.00	0.00	0.00	1	2024-11-14 19:08:19.031825+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	fa531888-27ec-4c77-b12d-1d1a1796c7cd
c950e488-650b-477e-8b59-3ef38a8ff981	Daun Kuning	Daun Kuning deskripsi lorem ipsum dolor set 	20000.00	20.00	5.00	0.00	0.00	10	2024-11-15 08:21:19.393557+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	122b0ded-a778-44f0-884e-deee4414117c
a1317297-e0c0-408b-bfcd-711cc2950bf8	Air Jordan	Air Jordan 1	1250000.00	10.00	20.00	0.00	0.00	1	2024-11-15 08:38:41.493612+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	122b0ded-a778-44f0-884e-deee4414117c
2480d7f6-31e9-4d4e-bbe4-32864a5ff43f	Tupperware	Tupperware deskripsi	20000.00	10.00	10.00	10.00	10.00	1	2024-11-15 08:47:41.027774+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	00000000-0000-0000-0000-000000000000
04a00983-a0f5-4f58-b715-b6805cff16c1	90s Shirt	90s shirt	100000.00	10.00	15.00	10.00	15.00	10	2024-11-15 08:52:53.259262+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	00000000-0000-0000-0000-000000000000
c1d1018d-1c37-4a18-961a-8e854ab69763	Gelas	deskripsi gelas	10000.00	10.00	1.00	16.00	10.00	1	2024-11-15 09:27:52.575293+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	122b0ded-a778-44f0-884e-deee4414117c
e394c367-7b93-4a49-9fe1-fd1ae9ec83c6	Piring	piring	10000.00	10.00	0.00	0.00	0.00	1	2024-11-15 09:30:24.803165+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201	6e099f03-ae50-4e10-887d-0b657e3a3d3b	9f92f2c6-4b80-450d-9920-215d77686bfe	00000000-0000-0000-0000-000000000000	122b0ded-a778-44f0-884e-deee4414117c
\.


--
-- Data for Name: tb_product_asset; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product_asset (id, asset, product_id, created_at, updated_at, deleted_at) FROM stdin;
357f369b-b2fd-434f-866c-25502ceae813	Konten  Csirt WEB.docx	56fe15ff-9c84-48a8-915b-da0013516bab	2024-11-12 17:42:23.02058+07	\N	\N
53dd751a-3cee-49b2-ac40-6c521c9221ef	Konten_Csirt_WEB7.docx	56fe15ff-9c84-48a8-915b-da0013516bab	2024-11-12 17:42:23.049092+07	\N	\N
6c3af4df-dd20-4dd7-aaef-7a58e2504df9	Konten  Csirt WEB.docx	7863f9c6-f97b-4c4a-aaf2-9d5f455338a4	2024-11-12 17:42:43.416367+07	\N	\N
28486ff8-337e-404e-aef5-53bfd4564f76	Konten_Csirt_WEB7.docx	7863f9c6-f97b-4c4a-aaf2-9d5f455338a4	2024-11-12 17:42:43.419892+07	\N	\N
54285e4b-1f56-4b63-b008-72acf0a3d6ff	Konten  Csirt WEB.docx	1a410d27-2b80-4618-83c6-1e7e2a429010	2024-11-12 17:42:57.843857+07	\N	\N
ceaa17c4-d540-421c-a189-1f2a2790d688	Konten_Csirt_WEB7.docx	1a410d27-2b80-4618-83c6-1e7e2a429010	2024-11-12 17:42:57.846848+07	\N	\N
9eddf686-4ded-4137-9457-e7f48310c9e0	Konten  Csirt WEB.docx	7d390fe3-65ae-4283-9652-60fe8ff518a9	2024-11-12 17:45:27.836445+07	\N	\N
ef22fb30-6a21-462d-9c67-d82ac900d104	Konten  Csirt WEB.docx	6f587fc0-e69d-4d1d-b92a-ee111b6aee9d	2024-11-13 08:02:31.286941+07	\N	\N
d620a3ab-ab22-4049-8a32-dd7b49252156	Konten_Csirt_WEB7.docx	6f587fc0-e69d-4d1d-b92a-ee111b6aee9d	2024-11-13 08:02:31.289819+07	\N	\N
96ad8b33-86d4-4272-b73c-4f64e1da6997	Konten  Csirt WEB.docx	56b6b45d-c81a-41eb-be73-921fa999e077	2024-11-13 08:02:35.367377+07	\N	\N
8393bcb2-bcb1-49e0-8f3f-6e40d24e1656	Konten_Csirt_WEB7.docx	56b6b45d-c81a-41eb-be73-921fa999e077	2024-11-13 08:02:35.368367+07	\N	\N
1f180c66-8f3c-485c-bfbf-b71db1e28c88	20241113T085302748Z742303	f15fd3a7-09f0-4162-96ba-ab92fed6f092	2024-11-13 15:53:02.754924+07	\N	\N
495c7d7f-923c-4d6d-b6c9-9ee8c2f8dac6	20241113T085302758Z119740	f15fd3a7-09f0-4162-96ba-ab92fed6f092	2024-11-13 15:53:02.758718+07	\N	\N
f9950880-8819-4ecc-8726-4657553e8c0e	20241113T085317690Z940434	9ebc3227-87f0-4118-a152-f0759e10e3a7	2024-11-13 15:53:17.691936+07	\N	\N
d503a6e1-4880-4669-9537-f9a03cf96341	20241113T085317694Z317182	9ebc3227-87f0-4118-a152-f0759e10e3a7	2024-11-13 15:53:17.695387+07	\N	\N
33c36be6-fddf-47ae-a445-96d7aadb1975	20241113T085515515Z031557	83aaef8a-e404-4e75-b707-d0968366f318	2024-11-13 15:55:15.522387+07	\N	\N
1e95ad83-d3c2-4685-a460-4f8ed9f0b0af	20241113T085515525Z314379	83aaef8a-e404-4e75-b707-d0968366f318	2024-11-13 15:55:15.525332+07	\N	\N
816db6f3-7ac2-44da-9ba3-b8a8c414a303	20241113T085620019Z619219.docx	8ad261de-e9c5-4743-a5e1-adcc87e93007	2024-11-13 15:56:20.021343+07	\N	\N
1e87aaee-548a-4ef6-89be-6bfa67913543	20241113T085620021Z079636.docx	8ad261de-e9c5-4743-a5e1-adcc87e93007	2024-11-13 15:56:20.022045+07	\N	\N
ddbf8a79-74e1-4552-b98f-440569d01a55	20241114T092730763Z671077.jpeg	20ce6f1a-1bb6-48a6-921c-4d22e7956641	2024-11-14 16:27:30.768562+07	\N	\N
9d400052-132d-47e4-8e55-2e1aa29abc2c	20241114T092730771Z354196.jpeg	20ce6f1a-1bb6-48a6-921c-4d22e7956641	2024-11-14 16:27:30.771536+07	\N	\N
f18faaa6-7542-406b-b024-bda22c4f7525	20241114T111137302Z147997.jpg	22b96f52-f5c5-4ef6-9e49-925a883bce64	2024-11-14 18:11:37.305655+07	\N	\N
b90b7916-4444-4e82-8ece-781203c36a5d	20241114T111137324Z085481.mp4	22b96f52-f5c5-4ef6-9e49-925a883bce64	2024-11-14 18:11:37.324633+07	\N	\N
5b264083-4e51-4ee4-9ce3-fd466771bc8c	20241114T112035103Z747715.jpg	0e4273d7-f0d4-4934-b989-ef6fcb219100	2024-11-14 18:20:35.111853+07	\N	\N
eb1ab443-ce86-4da3-ab7f-f4c538f827dd	20241114T112035112Z931454.jpg	0e4273d7-f0d4-4934-b989-ef6fcb219100	2024-11-14 18:20:35.112855+07	\N	\N
cd7a0f64-58fb-46a1-8103-ebac8c125041	20241114T112035137Z514425.mp4	0e4273d7-f0d4-4934-b989-ef6fcb219100	2024-11-14 18:20:35.138302+07	\N	\N
d119d40e-6512-4df6-9d66-2018f27b7730	20241114T120819043Z292720.jpg	de6c95c6-8ad7-4e7b-b0c0-1c92182974b6	2024-11-14 19:08:19.046357+07	\N	\N
7849f7f8-e6e5-404e-bcd3-6ef8fb36018e	20241114T120819048Z445738.mp4	de6c95c6-8ad7-4e7b-b0c0-1c92182974b6	2024-11-14 19:08:19.048725+07	\N	\N
e14ae0cc-397f-48e0-8386-524ddc9b1356	20241115T012119399Z999873.jpg	c950e488-650b-477e-8b59-3ef38a8ff981	2024-11-15 08:21:19.402103+07	\N	\N
ff5c1916-fcf7-47c9-9fe0-9c592c5a51eb	20241115T013841500Z824013.jpg	a1317297-e0c0-408b-bfcd-711cc2950bf8	2024-11-15 08:38:41.503179+07	\N	\N
8ee18029-13fe-4c50-aec1-f5d81bc751d1	20241115T013841515Z192423.jpg	a1317297-e0c0-408b-bfcd-711cc2950bf8	2024-11-15 08:38:41.515364+07	\N	\N
e84d6a6a-a72a-4859-aaa7-f2db0dfd5806	20241115T014741032Z710228.jpg	2480d7f6-31e9-4d4e-bbe4-32864a5ff43f	2024-11-15 08:47:41.034681+07	\N	\N
7e683add-5b09-4e51-beb6-c979719337ba	20241115T014741035Z333771.jpg	2480d7f6-31e9-4d4e-bbe4-32864a5ff43f	2024-11-15 08:47:41.035772+07	\N	\N
f07b4398-b330-46da-8636-31d21a31c8f5	20241115T015253263Z709122.jpg	04a00983-a0f5-4f58-b715-b6805cff16c1	2024-11-15 08:52:53.265896+07	\N	\N
52236690-ef94-4926-8d33-f942ea18258e	20241115T015253266Z259242.mp4	04a00983-a0f5-4f58-b715-b6805cff16c1	2024-11-15 08:52:53.266619+07	\N	\N
a6b73fe8-b037-43dc-a14e-29ada5a8c361	20241115T022752583Z857073.jpg	c1d1018d-1c37-4a18-961a-8e854ab69763	2024-11-15 09:27:52.585527+07	\N	\N
c75bb7f9-46c4-4b75-8416-c4ba81297ea7	20241115T022752607Z442600.mp4	c1d1018d-1c37-4a18-961a-8e854ab69763	2024-11-15 09:27:52.607376+07	\N	\N
e5a73374-6382-476b-9d4c-98b65ff5aede	20241115T023024808Z873461.jpg	e394c367-7b93-4a49-9fe1-fd1ae9ec83c6	2024-11-15 09:30:24.810072+07	\N	\N
\.


--
-- Data for Name: tb_product_category; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product_category (name, code, created_at, updated_at, deleted_at, id) FROM stdin;
Apparel	APL	2024-11-07 09:22:30.977191+07	\N	2024-11-07 10:17:37.377+07	5956076b-cd73-4d4a-b9f4-3190fd5ad057
Apparel	APL	2024-11-12 16:26:27.065706+07	\N	\N	6e099f03-ae50-4e10-887d-0b657e3a3d3b
\.


--
-- Data for Name: tb_product_category_child; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product_category_child (name, code, photo, created_at, updated_at, deleted_at, category_id, id) FROM stdin;
Racket	RKT	1	09:39:41.387394+07	\N	\N	1	0e61d5be-7ecd-4a6a-8f30-dcf750835c41
Sepatu	SPT	1	09:44:40.069286+07	\N	\N	1	b1993b52-31bc-472e-b9cd-8cc54dbd3198
\.


--
-- Data for Name: tb_product_condition; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product_condition (title, code, created_at, updated_at, deleted_at, id) FROM stdin;
Mint Conditions	MC	2024-11-07 08:46:57.910533+07	\N	2024-11-07 08:52:33.983+07	64260adc-75be-4d96-9382-f04aa08fbc3d
Good condition	GC	2024-11-12 16:28:09.926161+07	\N	\N	9f92f2c6-4b80-450d-9920-215d77686bfe
\.


--
-- Data for Name: tb_product_material; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_product_material (name, code, created_at, updated_at, deleted_at, id) FROM stdin;
Cotton	CTN	2024-11-15 08:16:11.24734+07	\N	\N	122b0ded-a778-44f0-884e-deee4414117c
\.


--
-- Data for Name: tb_shipping_method; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_shipping_method (id, name, code, image, created_at, updated_at) FROM stdin;
ddc0d74d-a00d-4c17-8ec3-ea6e9553f8f0	JNE Cargo	JNECARGO	20241128T030313477Z715742.jpeg	2024-11-28 10:03:13.484496+07	\N
\.


--
-- Data for Name: tb_user; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_user (username, email, first_name, last_name, profile_picture, is_verified, password, created_at, updated_at, deleted_at, id) FROM stdin;
lutfi	lutfitest@gmail.com	lutfi	ardiansyah	https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png	f	$2a$10$dHq1pqB5dIQXRG1SjV7q7uoJGP.hSAu1lI4iPQQO4VEk82AweHAXO	2024-11-12 15:40:07.889355+07	\N	\N	9a078ec7-43e6-4aa9-b8c4-62630bd820ab
dabes	dabes@gmail.com	dabes	123	https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png	f	$2a$10$FvIiJQN0O7E2OgR98S2KvOo/DdCAL5EIBNSRKGKbS3tHdvm6ZbRiW	2024-11-13 15:36:40.665256+07	\N	\N	db37231a-ff21-4675-bc7e-6fafe2199aaf
lutfi	lutfi@treeclouds.com	lutfi	ardiansyah	https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png	f	$2a$10$FyDMhj302zWh8vZUq3bzV.KVk8oFEaqN1LVfiXroreKFjHVPUxjyi	2024-11-14 13:15:43.044682+07	\N	\N	2d215eb1-fa41-4fbf-86e3-0d4218f5a156
Lutfi	lutfi020117@gmail.com	Lutfi	Ardiansyah	https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png	f	$2a$10$zQej5eA.bgjfyIxGH6dP1eEEQu7UJihSnhRr0.I0FWlgi9oY8E7pS	2024-11-14 18:17:38.830759+07	\N	\N	2e87eae7-eb26-4f7b-a74f-64501bcf9166
Fazril	fazril@gmail.com	Fazril	Ramadha	https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png	f	$2a$10$oIl0a.9/KmLf1hFPd.zYEeOfqL8uAqilQ3eyBYFFrsYE1M/xqLmeq	2024-11-14 19:06:49.047166+07	\N	\N	9d7344de-e080-4a35-8c01-05c082685201
\.


--
-- Data for Name: tb_wishlist; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tb_wishlist (id, product_id, user_id, created_at, updated_at, deleted_at) FROM stdin;
e5226731-0e6c-4ece-8e5c-10eccae4563e	22b96f52-f5c5-4ef6-9e49-925a883bce64	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2024-11-21 17:42:01.273555+07	\N	\N
1e87502a-4b1a-406a-83a0-1ccb64cf2028	22b96f52-f5c5-4ef6-9e49-925a883bce64	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2024-11-21 17:24:31.022359+07	2024-11-21 17:47:24.644821+07	2024-11-21 17:47:24.644+07
aa4e7bff-5cc0-46ae-8e30-34b948397529	22b96f52-f5c5-4ef6-9e49-925a883bce64	2e87eae7-eb26-4f7b-a74f-64501bcf9166	2024-11-21 17:38:53.083071+07	2024-11-21 17:47:39.992168+07	2024-11-21 17:47:39.991+07
\.


--
-- Name: brand_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.brand_id_seq', 1, false);


--
-- Name: product_category_child_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.product_category_child_id_seq', 8, true);


--
-- Name: product_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.product_category_id_seq', 1, true);


--
-- Name: product_material_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.product_material_id_seq', 1, false);


--
-- Name: tb_product_condition_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.tb_product_condition_id_seq', 5, true);


--
-- Name: tb_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lutfi
--

SELECT pg_catalog.setval('public.tb_user_id_seq', 15, true);


--
-- Name: tb_offering tb_offering_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_offering
    ADD CONSTRAINT tb_offering_pkey PRIMARY KEY (id);


--
-- Name: tb_order_items tb_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_order_items
    ADD CONSTRAINT tb_order_items_pkey PRIMARY KEY (id);


--
-- Name: tb_order_products tb_order_products_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_order_products
    ADD CONSTRAINT tb_order_products_pkey PRIMARY KEY (id);


--
-- Name: tb_order_shipping tb_order_shipping_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_order_shipping
    ADD CONSTRAINT tb_order_shipping_pkey PRIMARY KEY (id);


--
-- Name: tb_orders tb_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_orders
    ADD CONSTRAINT tb_orders_pkey PRIMARY KEY (id);


--
-- Name: tb_product tb_product_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_product
    ADD CONSTRAINT tb_product_pkey PRIMARY KEY (id);


--
-- Name: tb_shipping_method tb_shipping_method_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_shipping_method
    ADD CONSTRAINT tb_shipping_method_pkey PRIMARY KEY (id);


--
-- Name: tb_user tb_user_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tb_user
    ADD CONSTRAINT tb_user_pkey PRIMARY KEY (id);


--
-- Name: tb_delivery_address updated_at; Type: TRIGGER; Schema: public; Owner: lutfi
--

CREATE TRIGGER updated_at BEFORE UPDATE ON public.tb_delivery_address FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: tb_offering updated_at; Type: TRIGGER; Schema: public; Owner: lutfi
--

CREATE TRIGGER updated_at BEFORE UPDATE ON public.tb_offering FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: tb_product updated_at; Type: TRIGGER; Schema: public; Owner: lutfi
--

CREATE TRIGGER updated_at BEFORE UPDATE ON public.tb_product FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: tb_product_asset updated_at; Type: TRIGGER; Schema: public; Owner: lutfi
--

CREATE TRIGGER updated_at BEFORE UPDATE ON public.tb_product_asset FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: tb_wishlist updated_at; Type: TRIGGER; Schema: public; Owner: lutfi
--

CREATE TRIGGER updated_at BEFORE UPDATE ON public.tb_wishlist FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- PostgreSQL database dump complete
--

