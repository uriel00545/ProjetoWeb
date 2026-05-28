--
-- PostgreSQL database dump
--

\restrict UVGa61pUSh5lGi6Kg6zGFfCuSIItncfZQMftZzeN0kGad9DFXpyAnORq0hNmpmh

-- Dumped from database version 14.15 (Ubuntu 14.15-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

-- Started on 2026-05-15 08:54:00 -04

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
-- TOC entry 3400 (class 0 OID 0)
-- Dependencies: 211
-- Name: categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_id_seq OWNED BY public.categoria.id;


--
-- TOC entry 218 (class 1259 OID 22616)
-- Name: item_venda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item_venda (
    id integer NOT NULL,
    venda_id integer NOT NULL,
    produto_id integer NOT NULL,
    quantidade integer,
    valor_unitario numeric(10,2),
    valor_total numeric(10,2)
);


ALTER TABLE public.item_venda OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 22615)
-- Name: item_venda_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.item_venda_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.item_venda_id_seq OWNER TO postgres;

--
-- TOC entry 3401 (class 0 OID 0)
-- Dependencies: 217
-- Name: item_venda_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.item_venda_id_seq OWNED BY public.item_venda.id;


--
-- TOC entry 216 (class 1259 OID 22609)
-- Name: produto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.produto (
    id integer NOT NULL,
    descricao character varying(100),
    valor_venda numeric(10,2)
);


ALTER TABLE public.produto OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 22608)
-- Name: produto_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.produto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.produto_id_seq OWNER TO postgres;

--
-- TOC entry 3402 (class 0 OID 0)
-- Dependencies: 215
-- Name: produto_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.produto_id_seq OWNED BY public.produto.id;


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
-- TOC entry 3403 (class 0 OID 0)
-- Dependencies: 209
-- Name: usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_seq OWNED BY public.usuario.id;


--
-- TOC entry 214 (class 1259 OID 22602)
-- Name: venda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.venda (
    id integer NOT NULL,
    data date NOT NULL,
    usuario_id integer NOT NULL,
    documento character varying(15),
    valor numeric(10,2)
);


ALTER TABLE public.venda OWNER TO postgres;

--
-- TOC entry 213 (class 1259 OID 22601)
-- Name: venda_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.venda_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.venda_id_seq OWNER TO postgres;

--
-- TOC entry 3404 (class 0 OID 0)
-- Dependencies: 213
-- Name: venda_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.venda_id_seq OWNED BY public.venda.id;


--
-- TOC entry 3230 (class 2604 OID 22342)
-- Name: categoria id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria ALTER COLUMN id SET DEFAULT nextval('public.categoria_id_seq'::regclass);


--
-- TOC entry 3233 (class 2604 OID 22619)
-- Name: item_venda id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_venda ALTER COLUMN id SET DEFAULT nextval('public.item_venda_id_seq'::regclass);


--
-- TOC entry 3232 (class 2604 OID 22612)
-- Name: produto id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produto ALTER COLUMN id SET DEFAULT nextval('public.produto_id_seq'::regclass);


--
-- TOC entry 3229 (class 2604 OID 21537)
-- Name: usuario id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id SET DEFAULT nextval('public.usuario_id_seq'::regclass);


--
-- TOC entry 3231 (class 2604 OID 22605)
-- Name: venda id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venda ALTER COLUMN id SET DEFAULT nextval('public.venda_id_seq'::regclass);


--
-- TOC entry 3387 (class 0 OID 22339)
-- Dependencies: 212
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categoria VALUES (1, 'Posto');
INSERT INTO public.categoria VALUES (2, 'Escritorio');
INSERT INTO public.categoria VALUES (4, 'Academia');
INSERT INTO public.categoria VALUES (3, 'Mecanica');
INSERT INTO public.categoria VALUES (6, 'Agencia');


--
-- TOC entry 3393 (class 0 OID 22616)
-- Dependencies: 218
-- Data for Name: item_venda; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.item_venda VALUES (1, 1, 4, 5, 6.00, 30.00);
INSERT INTO public.item_venda VALUES (8, 6, 1, 1, 5.00, 5.00);
INSERT INTO public.item_venda VALUES (10, 6, 4, 1, 6.00, 6.00);
INSERT INTO public.item_venda VALUES (11, 4, 3, 1, 9.00, 9.00);


--
-- TOC entry 3391 (class 0 OID 22609)
-- Dependencies: 216
-- Data for Name: produto; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.produto VALUES (1, 'laranja', 5.00);
INSERT INTO public.produto VALUES (2, 'maça', 7.00);
INSERT INTO public.produto VALUES (3, 'arroz', 9.00);
INSERT INTO public.produto VALUES (4, 'feijão', 6.00);


--
-- TOC entry 3385 (class 0 OID 21534)
-- Dependencies: 210
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.usuario VALUES (2, 'Bianca', '2345-6789', 'bianca@gmail.com', 'Publicador', 3, NULL);
INSERT INTO public.usuario VALUES (4, 'bernadete', '1234', 'bernadete@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (9, 'Zico - Galinho de Ouro', '8948958', 'zico@gmail.com', 'Publicador', 3, NULL);
INSERT INTO public.usuario VALUES (10, 'Chico Bento', '1234', 'chico.bento@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (8, 'Carlos Henrique Duarte', '9999-8888', 'carlos.henrique@gmail.com', 'Leitor', 3, NULL);
INSERT INTO public.usuario VALUES (16, 'teste', '1234', 'teste@gmail.com', 'Leitor', 4, NULL);
INSERT INTO public.usuario VALUES (17, 'teste@gmail.com', '1', 'teste@gmail.com', 'Leitor', 4, NULL);
INSERT INTO public.usuario VALUES (15, 'teste', '1234', 'teste@gmail.com', 'Leitor', 2, 'ec42410320547e7963c115d312fbdeca.jpeg');
INSERT INTO public.usuario VALUES (19, NULL, NULL, NULL, NULL, NULL, NULL);


--
-- TOC entry 3389 (class 0 OID 22602)
-- Dependencies: 214
-- Data for Name: venda; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.venda VALUES (2, '2026-05-08', 2, 'nf 123', 0.00);
INSERT INTO public.venda VALUES (1, '2026-05-08', 9, 'teste', 30.00);
INSERT INTO public.venda VALUES (3, '2026-05-14', 4, 'teste', 0.00);
INSERT INTO public.venda VALUES (6, '2026-05-15', 10, 'nf 1234', 11.00);
INSERT INTO public.venda VALUES (4, '2026-05-15', 10, 'nf 10101', 9.00);


--
-- TOC entry 3405 (class 0 OID 0)
-- Dependencies: 211
-- Name: categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categoria_id_seq', 6, true);


--
-- TOC entry 3406 (class 0 OID 0)
-- Dependencies: 217
-- Name: item_venda_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.item_venda_id_seq', 11, true);


--
-- TOC entry 3407 (class 0 OID 0)
-- Dependencies: 215
-- Name: produto_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.produto_id_seq', 4, true);


--
-- TOC entry 3408 (class 0 OID 0)
-- Dependencies: 209
-- Name: usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_seq', 19, true);


--
-- TOC entry 3409 (class 0 OID 0)
-- Dependencies: 213
-- Name: venda_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.venda_id_seq', 6, true);


--
-- TOC entry 3237 (class 2606 OID 22344)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id);


--
-- TOC entry 3243 (class 2606 OID 22621)
-- Name: item_venda item_venda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_venda
    ADD CONSTRAINT item_venda_pkey PRIMARY KEY (id, venda_id, produto_id);


--
-- TOC entry 3241 (class 2606 OID 22614)
-- Name: produto produto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produto
    ADD CONSTRAINT produto_pkey PRIMARY KEY (id);


--
-- TOC entry 3235 (class 2606 OID 21539)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id);


--
-- TOC entry 3239 (class 2606 OID 22607)
-- Name: venda venda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venda
    ADD CONSTRAINT venda_pkey PRIMARY KEY (id);


--
-- TOC entry 3244 (class 2606 OID 22662)
-- Name: item_venda fk_venda_item_venda; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_venda
    ADD CONSTRAINT fk_venda_item_venda FOREIGN KEY (venda_id) REFERENCES public.venda(id) ON DELETE CASCADE NOT VALID;


--
-- TOC entry 3399 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2026-05-15 08:54:00 -04

--
-- PostgreSQL database dump complete
--

\unrestrict UVGa61pUSh5lGi6Kg6zGFfCuSIItncfZQMftZzeN0kGad9DFXpyAnORq0hNmpmh

