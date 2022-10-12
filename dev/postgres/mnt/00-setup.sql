-- /*
--     SETUP
-- */
-- -- Set up Realtime
create schema if not exists realtime;

-- -- create table

-- -- --
-- -- -- PostgreSQL database dump
-- -- --

-- -- -- Dumped from database version 14.5
-- -- -- Dumped by pg_dump version 14.5

-- -- -- Started on 2022-10-11 11:04:10 WIB

-- -- SET statement_timeout = 0;
-- -- SET lock_timeout = 0;
-- -- SET idle_in_transaction_session_timeout = 0;
-- -- SET client_encoding = 'UTF8';
-- -- SET standard_conforming_strings = on;
-- -- SELECT pg_catalog.set_config('search_path', '', false);
-- -- SET check_function_bodies = false;
-- -- SET xmloption = content;
-- -- SET client_min_messages = warning;
-- -- SET row_security = off;

-- -- --
-- -- -- TOC entry 3643 (class 1262 OID 28891)
-- -- -- Name: replicator_dev; Type: DATABASE; Schema: -; Owner: postgres
-- -- --

-- -- CREATE DATABASE replicator_dev WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE = 'en_US.UTF-8';


-- -- ALTER DATABASE replicator_dev OWNER TO postgres;

-- -- \connect replicator_dev

-- -- SET statement_timeout = 0;
-- -- SET lock_timeout = 0;
-- -- SET idle_in_transaction_session_timeout = 0;
-- -- SET client_encoding = 'UTF8';
-- -- SET standard_conforming_strings = on;
-- -- SELECT pg_catalog.set_config('search_path', '', false);
-- -- SET check_function_bodies = false;
-- -- SET xmloption = content;
-- -- SET client_min_messages = warning;
-- -- SET row_security = off;

-- -- --
-- -- -- TOC entry 3 (class 2615 OID 2200)
-- -- -- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
-- -- --

-- -- CREATE SCHEMA public;


-- -- ALTER SCHEMA public OWNER TO postgres;

-- -- --
-- -- -- TOC entry 3644 (class 0 OID 0)
-- -- -- Dependencies: 3
-- -- -- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
-- -- --

-- -- COMMENT ON SCHEMA public IS 'standard public schema';


-- -- SET default_tablespace = '';

-- -- SET default_table_access_method = heap;

-- -- --
-- -- -- TOC entry 213 (class 1259 OID 28919)
-- -- -- Name: failed_order_transitions; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.failed_order_transitions (
-- --     id bigint NOT NULL,
-- --     order_client_id uuid NOT NULL,
-- --     type character varying(255),
-- --     error bytea NOT NULL,
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL
-- -- );


-- -- ALTER TABLE public.failed_order_transitions OWNER TO postgres;

-- -- --
-- -- -- TOC entry 212 (class 1259 OID 28918)
-- -- -- Name: failed_order_transitions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE SEQUENCE public.failed_order_transitions_id_seq
-- --     START WITH 1
-- --     INCREMENT BY 1
-- --     NO MINVALUE
-- --     NO MAXVALUE
-- --     CACHE 1;


-- -- ALTER TABLE public.failed_order_transitions_id_seq OWNER TO postgres;

-- -- --
-- -- -- TOC entry 3645 (class 0 OID 0)
-- -- -- Dependencies: 212
-- -- -- Name: failed_order_transitions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
-- -- --

-- -- ALTER SEQUENCE public.failed_order_transitions_id_seq OWNED BY public.failed_order_transitions.id;


-- -- --
-- -- -- TOC entry 215 (class 1259 OID 28942)
-- -- -- Name: main_order_events; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.main_order_events (
-- --     id uuid NOT NULL,
-- --     main_order_id uuid NOT NULL,
-- --     message_type character varying(255) NOT NULL,
-- --     event jsonb NOT NULL,
-- --     context jsonb NOT NULL,
-- --     sequence_number integer,
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL
-- -- );


-- -- ALTER TABLE public.main_order_events OWNER TO postgres;

-- -- --
-- -- -- TOC entry 214 (class 1259 OID 28932)
-- -- -- Name: main_orders; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.main_orders (
-- --     id uuid NOT NULL,
-- --     client_token character varying(255) NOT NULL,
-- --     account_id character varying(255) NOT NULL,
-- --     credential_id bytea,
-- --     product_symbol character varying(255) NOT NULL,
-- --     side character varying(255) NOT NULL,
-- --     time_in_force character varying(255) NOT NULL,
-- --     limit_price numeric,
-- --     limit_qty numeric,
-- --     limit_amount numeric,
-- --     minimum_qty numeric,
-- --     visible_qty numeric,
-- --     cumulative_qty numeric DEFAULT 0,
-- --     cumulative_amount numeric DEFAULT 0,
-- --     trigger_price numeric,
-- --     trailing_distance_type character varying(1),
-- --     trailing_distance_price numeric,
-- --     trailing_distance_step numeric,
-- --     type character varying(255) NOT NULL,
-- --     limit_by character varying(255) NOT NULL,
-- --     status character varying(255) NOT NULL,
-- --     closed boolean,
-- --     accepted_at bigint NOT NULL,
-- --     replacement_token character varying(255),
-- --     modify_tokens character varying(255)[],
-- --     replacement_id uuid,
-- --     version integer,
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL,
-- --     trades_count integer DEFAULT 0
-- -- );


-- -- ALTER TABLE public.main_orders OWNER TO postgres;

-- -- --
-- -- -- TOC entry 211 (class 1259 OID 28906)
-- -- -- Name: order_transitions; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.order_transitions (
-- --     id uuid NOT NULL,
-- --     order_client_id uuid,
-- --     transition jsonb NOT NULL,
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL
-- -- );


-- -- ALTER TABLE public.order_transitions OWNER TO postgres;

-- -- --
-- -- -- TOC entry 210 (class 1259 OID 28897)
-- -- -- Name: orders; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.orders (
-- --     client_id uuid NOT NULL,
-- --     close boolean,
-- --     credential character varying(255) NOT NULL,
-- --     cumulative_qty numeric NOT NULL,
-- --     last_received_at timestamp(0) without time zone,
-- --     last_venue_timestamp timestamp(0) without time zone,
-- --     leaves_qty numeric NOT NULL,
-- --     post_only boolean NOT NULL,
-- --     price numeric NOT NULL,
-- --     product_symbol character varying(255) NOT NULL,
-- --     product_type character varying(255) NOT NULL,
-- --     qty numeric NOT NULL,
-- --     side character varying(255) NOT NULL,
-- --     status character varying(255) NOT NULL,
-- --     time_in_force character varying(255) NOT NULL,
-- --     type character varying(255) NOT NULL,
-- --     venue character varying(255) NOT NULL,
-- --     venue_order_id character varying(255),
-- --     venue_product_symbol character varying(255) NOT NULL,
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL,
-- --     main_order_id uuid,
-- --     amount numeric
-- -- );


-- -- ALTER TABLE public.orders OWNER TO postgres;

-- -- --
-- -- -- TOC entry 216 (class 1259 OID 28950)
-- -- -- Name: pending_events; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.pending_events (
-- --     id uuid NOT NULL,
-- --     main_order_id uuid NOT NULL,
-- --     message_type character varying(255) NOT NULL,
-- --     event jsonb NOT NULL,
-- --     context jsonb NOT NULL,
-- --     pending_ids character varying(255)[],
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL
-- -- );


-- -- ALTER TABLE public.pending_events OWNER TO postgres;

-- -- --
-- -- -- TOC entry 209 (class 1259 OID 28892)
-- -- -- Name: schema_migrations; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.schema_migrations (
-- --     version bigint NOT NULL,
-- --     inserted_at timestamp(0) without time zone
-- -- );


-- -- ALTER TABLE public.schema_migrations OWNER TO postgres;

-- -- --
-- -- -- TOC entry 217 (class 1259 OID 28958)
-- -- -- Name: trades; Type: TABLE; Schema: public; Owner: postgres
-- -- --

-- -- CREATE TABLE public.trades (
-- --     id uuid NOT NULL,
-- --     account_id character varying(255) NOT NULL,
-- --     main_order_id uuid NOT NULL,
-- --     product_symbol character varying(255) NOT NULL,
-- --     execution_id character varying(255),
-- --     venue_price numeric,
-- --     venue_qty numeric,
-- --     venue_fee numeric,
-- --     venue_fee_asset character varying(255),
-- --     "timestamp" bigint,
-- --     liquidity_flag character varying(255),
-- --     close_order boolean,
-- --     venue_id character varying(255),
-- --     venue_client_id uuid,
-- --     venue_order_id character varying(255),
-- --     qty numeric,
-- --     price numeric,
-- --     amount numeric,
-- --     fee numeric,
-- --     fee_asset character varying(255),
-- --     tax numeric,
-- --     tax_asset character varying(255),
-- --     inserted_at timestamp without time zone NOT NULL,
-- --     updated_at timestamp without time zone NOT NULL
-- -- );


-- -- ALTER TABLE public.trades OWNER TO postgres;

-- -- --
-- -- -- TOC entry 3459 (class 2604 OID 28922)
-- -- -- Name: failed_order_transitions id; Type: DEFAULT; Schema: public; Owner: postgres
-- -- --

-- -- ALTER TABLE ONLY public.failed_order_transitions ALTER COLUMN id SET DEFAULT nextval('public.failed_order_transitions_id_seq'::regclass);


-- -- --
-- -- -- TOC entry 3633 (class 0 OID 28919)
-- -- -- Dependencies: 213
-- -- -- Data for Name: failed_order_transitions; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3635 (class 0 OID 28942)
-- -- -- Dependencies: 215
-- -- -- Data for Name: main_order_events; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3634 (class 0 OID 28932)
-- -- -- Dependencies: 214
-- -- -- Data for Name: main_orders; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3631 (class 0 OID 28906)
-- -- -- Dependencies: 211
-- -- -- Data for Name: order_transitions; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3630 (class 0 OID 28897)
-- -- -- Dependencies: 210
-- -- -- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3636 (class 0 OID 28950)
-- -- -- Dependencies: 216
-- -- -- Data for Name: pending_events; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3629 (class 0 OID 28892)
-- -- -- Dependencies: 209
-- -- -- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --

-- -- INSERT INTO public.schema_migrations VALUES (20210423034544, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20210425062629, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20210503193934, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220325032700, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220326020200, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220616020200, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220901032000, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220901150312, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220906093934, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220916100001, '2022-10-11 03:59:43');
-- -- INSERT INTO public.schema_migrations VALUES (20220929225312, '2022-10-11 03:59:43');


-- -- --
-- -- -- TOC entry 3637 (class 0 OID 28958)
-- -- -- Dependencies: 217
-- -- -- Data for Name: trades; Type: TABLE DATA; Schema: public; Owner: postgres
-- -- --



-- -- --
-- -- -- TOC entry 3646 (class 0 OID 0)
-- -- -- Dependencies: 212
-- -- -- Name: failed_order_transitions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
-- -- --

-- -- SELECT pg_catalog.setval('public.failed_order_transitions_id_seq', 1, false);


-- -- --
-- -- -- TOC entry 3474 (class 2606 OID 28926)
-- -- -- Name: failed_order_transitions failed_order_transitions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
-- -- --

-- -- ALTER TABLE ONLY public.failed_order_transitions
-- --     ADD CONSTRAINT failed_order_transitions_pkey PRIMARY KEY (id);


-- -- --
-- -- -- TOC entry 3480 (class 2606 OID 28948)
-- -- -- Name: main_order_events main_order_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
-- -- --

-- -- ALTER TABLE ONLY public.main_order_events
-- --     ADD CONSTRAINT main_order_events_pkey PRIMARY KEY (id);

-- -- ALTER TABLE ONLY public.main_orders
-- --     ADD CONSTRAINT main_orders_pkey PRIMARY KEY (id);

-- -- ALTER TABLE ONLY public.order_transitions
-- --     ADD CONSTRAINT order_transitions_pkey PRIMARY KEY (id);

-- -- ALTER TABLE ONLY public.orders
-- --     ADD CONSTRAINT orders_pkey PRIMARY KEY (client_id);

-- -- ALTER TABLE ONLY public.pending_events
-- --     ADD CONSTRAINT pending_events_pkey PRIMARY KEY (id);

-- -- ALTER TABLE ONLY public.schema_migrations
-- --     ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);

-- -- ALTER TABLE ONLY public.trades
-- --     ADD CONSTRAINT trades_pkey PRIMARY KEY (id);

-- -- CREATE INDEX main_order_events_main_order_id_index ON public.main_order_events USING btree (main_order_id);
-- -- CREATE INDEX main_orders_account_id_client_token_index ON public.main_orders USING btree (account_id, client_token);
-- -- CREATE INDEX orders_client_id_status_index ON public.orders USING btree (client_id, status);
-- -- CREATE INDEX orders_inserted_at_index ON public.orders USING btree (inserted_at);
-- -- CREATE INDEX orders_main_order_id_index ON public.orders USING btree (main_order_id);
-- -- CREATE INDEX orders_venue_venue_order_id_index ON public.orders USING btree (venue, venue_order_id);
-- -- CREATE INDEX pending_events_main_order_id_index ON public.pending_events USING btree (main_order_id);
-- -- CREATE INDEX trades_account_id_index ON public.trades USING btree (account_id);
-- -- CREATE INDEX trades_main_order_id_index ON public.trades USING btree (main_order_id);

-- -- ALTER TABLE ONLY public.failed_order_transitions
-- --     ADD CONSTRAINT failed_order_transitions_order_client_id_fkey FOREIGN KEY (order_client_id) REFERENCES public.orders(client_id) ON DELETE CASCADE;

-- -- ALTER TABLE ONLY public.order_transitions
-- --     ADD CONSTRAINT order_transitions_order_client_id_fkey FOREIGN KEY (order_client_id) REFERENCES public.orders(client_id) ON DELETE CASCADE;

-- -- -- END OF CREATE TABLE

-- create publication supabase_realtime
--   for table main_orders, orders, order_transitions, failed_order_transitions, pending_events, trades, events
--   with (publish = 'insert, update');

-- -- Set REPLICA IDENTITY to FULL to receive the old record (previous values)
-- alter table main_orders replica identity full;
-- alter table orders replica identity full;
-- alter table order_transitions replica identity full;
-- alter table failed_order_transitions replica identity full;
-- alter table pending_events replica identity full;
-- alter table trades replica identity full;
-- alter table events replica identity full;

