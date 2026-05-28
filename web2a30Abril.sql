--
-- PostgreSQL database dump
--

\restrict hKNVqMJFVTYh9OVYwDyuJWJ44niDTSCTCpai6xVTgaPLYNWzcvhtp5WgUc71lrb

-- Dumped from database version 14.15 (Ubuntu 14.15-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

-- Started on 2026-04-30 08:25:09 -04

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
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 212 (class 1259 OID 22339)
-- Name: categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria (
    id integer NOT NULL,
    descricao character varying(100)
);


ALTER TABLE public.categoria OWNER TO postgres;

--
-- TOC entry 211 (class 1259 OID 22338)
-- Name: categoria_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_id_seq OWNER TO postgres;

--
-- TOC entry 3369 (class 0 OID 0)
-- Dependencies: 211
-- Name: categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_id_seq OWNED BY public.categoria.id;


--
-- TOC entry 210 (class 1259 OID 21534)
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id integer NOT NULL,
    nome character varying(100),
    telefone character varying(100),
    email character varying(100),
    tipo character varying(20),
    categoria_id integer,
    foto character varying(50)
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- TOC entry 209 (class 1259 OID 21533)
-- Name: usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_seq OWNER TO postgres;

--
-- TOC entry 3370 (class 0 OID 0)
-- Dependencies: 209
-- Name: usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_seq OWNED BY public.usuario.id;


--
-- TOC entry 3215 (class 2604 OID 22342)
-- Name: categoria id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria ALTER COLUMN id SET DEFAULT nextval('public.categoria_id_seq'::regclass);


--
-- TOC entry 3214 (class 2604 OID 21537)
-- Name: usuario id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id SET DEFAULT nextval('public.usuario_id_seq'::regclass);


--
-- TOC entry 3362 (class 0 OID 22339)
-- Dependencies: 212
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categoria VALUES (1, 'Posto');
INSERT INTO public.categoria VALUES (2, 'Escritorio');
INSERT INTO public.categoria VALUES (4, 'Academia');
INSERT INTO public.categoria VALUES (3, 'Mecanica');
INSERT INTO public.categoria VALUES (6, 'Agencia');


--
-- TOC entry 3360 (class 0 OID 21534)
-- Dependencies: 210
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.usuario VALUES (2, 'Bianca', '2345-6789', 'bianca@gmail.com', 'Publicador', 3, NULL);
INSERT INTO public.usuario VALUES (4, 'bernadete', '1234', 'bernadete@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (9, 'Zico - Galinho de Ouro', '8948958', 'zico@gmail.com', 'Publicador', 3, NULL);
INSERT INTO public.usuario VALUES (10, 'Chico Bento', '1234', 'chico.bento@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (8, 'Carlos Henrique Duarte', '9999-8888', 'carlos.henrique@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (15, 'teste', '1234', 'teste@gmail.com', 'Leitor', 2, NULL);
INSERT INTO public.usuario VALUES (16, 'teste', '1234', 'teste@gmail.com', 'Leitor', 4, NULL);
INSERT INTO public.usuario VALUES (17, 'teste@gmail.com', '1', 'teste@gmail.com', 'Leitor', 4, NULL);


--
-- TOC entry 3371 (class 0 OID 0)
-- Dependencies: 211
-- Name: categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categoria_id_seq', 6, true);


--
-- TOC entry 3372 (class 0 OID 0)
-- Dependencies: 209
-- Name: usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_seq', 18, true);


--
-- TOC entry 3219 (class 2606 OID 22344)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id);


--
-- TOC entry 3217 (class 2606 OID 21539)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id);


--
-- TOC entry 3368 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2026-04-30 08:25:09 -04

--
-- PostgreSQL database dump complete
--

\unrestrict hKNVqMJFVTYh9OVYwDyuJWJ44niDTSCTCpai6xVTgaPLYNWzcvhtp5WgUc71lrb

