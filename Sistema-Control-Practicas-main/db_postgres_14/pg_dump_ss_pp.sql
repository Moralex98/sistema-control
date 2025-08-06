--
-- PostgreSQL database dump
--

-- Dumped from database version 14.10
-- Dumped by pg_dump version 14.10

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
-- Name: administrador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.administrador (
    id_administrador bigint NOT NULL,
    nombre_administrador character varying(100) NOT NULL,
    correo_electronico character varying(100) NOT NULL,
    telefono character varying(20),
    apellido_administrador character varying(255) NOT NULL,
    id_usuario bigint
);


ALTER TABLE public.administrador OWNER TO postgres;

--
-- Name: administrador_id_administrador_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.administrador_id_administrador_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.administrador_id_administrador_seq OWNER TO postgres;

--
-- Name: administrador_id_administrador_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.administrador_id_administrador_seq OWNED BY public.administrador.id_administrador;


--
-- Name: archivos_programa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.archivos_programa (
    nombre_archivo character varying(255) NOT NULL,
    ruta_archivo character varying(255) NOT NULL,
    id_programa bigint,
    id_archivo_programa bigint NOT NULL
);


ALTER TABLE public.archivos_programa OWNER TO postgres;

--
-- Name: archivos_programa_id_archivo_programa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.archivos_programa_id_archivo_programa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.archivos_programa_id_archivo_programa_seq OWNER TO postgres;

--
-- Name: archivos_programa_id_archivo_programa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.archivos_programa_id_archivo_programa_seq OWNED BY public.archivos_programa.id_archivo_programa;


--
-- Name: carrera; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carrera (
    id_carrera bigint NOT NULL,
    nombre_carrera character varying(100) NOT NULL
);


ALTER TABLE public.carrera OWNER TO postgres;

--
-- Name: carrera_id_carrera_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.carrera_id_carrera_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.carrera_id_carrera_seq OWNER TO postgres;

--
-- Name: carrera_id_carrera_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.carrera_id_carrera_seq OWNED BY public.carrera.id_carrera;


--
-- Name: empresa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.empresa (
    id_empresa bigint NOT NULL,
    apellidos_responsable character varying(255),
    correo_empresa character varying(255),
    nombre_responsable character varying(255),
    puesto_responsable character varying(255),
    sexo_responsable character varying(255),
    direccion_empresa character varying(255),
    nombre_empresa character varying(255),
    telefono_empresa character varying(255)
);


ALTER TABLE public.empresa OWNER TO postgres;

--
-- Name: empresa_id_empresa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.empresa_id_empresa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.empresa_id_empresa_seq OWNER TO postgres;

--
-- Name: empresa_id_empresa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.empresa_id_empresa_seq OWNED BY public.empresa.id_empresa;


--
-- Name: estudiante; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estudiante (
    matricula character varying(30) NOT NULL,
    apellido character varying(100) NOT NULL,
    nombre character varying(100) NOT NULL,
    correo_electronico character varying(100) NOT NULL,
    telefono character varying(20),
    semestre character varying(10),
    grupo character varying(5),
    id_carrera bigint,
    id_usuario bigint
);


ALTER TABLE public.estudiante OWNER TO postgres;

--
-- Name: eventos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventos (
    id_evento bigint NOT NULL,
    descripcion text NOT NULL,
    fecha_fin timestamp(6) without time zone NOT NULL,
    fecha_inicio timestamp(6) without time zone NOT NULL,
    tipo_programa character varying(255),
    titulo character varying(255) NOT NULL
);


ALTER TABLE public.eventos OWNER TO postgres;

--
-- Name: eventos_id_evento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventos_id_evento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.eventos_id_evento_seq OWNER TO postgres;

--
-- Name: eventos_id_evento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventos_id_evento_seq OWNED BY public.eventos.id_evento;


--
-- Name: programa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.programa (
    id_programa bigint NOT NULL,
    fecha_inicio date,
    fecha_fin date,
    id_tipo_programa bigint,
    matricula character varying(255),
    estado_avance character varying(255),
    total_horas integer NOT NULL,
    id_empresa bigint,
    descripcion_proyecto text,
    titulo_proyecto character varying(255),
    CONSTRAINT programa_estado_avance_check CHECK (((estado_avance)::text = ANY ((ARRAY['NO_INICIADO'::character varying, 'EN_PROGRESO'::character varying, 'COMPLETADO'::character varying])::text[])))
);


ALTER TABLE public.programa OWNER TO postgres;

--
-- Name: programa_id_programa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.programa_id_programa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.programa_id_programa_seq OWNER TO postgres;

--
-- Name: programa_id_programa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.programa_id_programa_seq OWNED BY public.programa.id_programa;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id_rol bigint NOT NULL,
    nombre_rol character varying(50) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- Name: roles_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.roles_id_rol_seq OWNER TO postgres;

--
-- Name: roles_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_rol_seq OWNED BY public.roles.id_rol;


--
-- Name: tipo_programa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_programa (
    id_tipo_programa bigint NOT NULL,
    nombre_tipo_programa character varying(50) NOT NULL,
    descripcion text
);


ALTER TABLE public.tipo_programa OWNER TO postgres;

--
-- Name: tipo_programa_id_tipo_programa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tipo_programa_id_tipo_programa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tipo_programa_id_tipo_programa_seq OWNER TO postgres;

--
-- Name: tipo_programa_id_tipo_programa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tipo_programa_id_tipo_programa_seq OWNED BY public.tipo_programa.id_tipo_programa;


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id bigint NOT NULL,
    username character varying(50) NOT NULL,
    password text NOT NULL,
    id_rol bigint,
    administrador_id_administrador bigint,
    estudiante_matricula character varying(255)
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usuarios_id_usuario_seq OWNER TO postgres;

--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_usuario_seq OWNED BY public.usuarios.id;


--
-- Name: administrador id_administrador; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador ALTER COLUMN id_administrador SET DEFAULT nextval('public.administrador_id_administrador_seq'::regclass);


--
-- Name: archivos_programa id_archivo_programa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.archivos_programa ALTER COLUMN id_archivo_programa SET DEFAULT nextval('public.archivos_programa_id_archivo_programa_seq'::regclass);


--
-- Name: carrera id_carrera; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carrera ALTER COLUMN id_carrera SET DEFAULT nextval('public.carrera_id_carrera_seq'::regclass);


--
-- Name: empresa id_empresa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empresa ALTER COLUMN id_empresa SET DEFAULT nextval('public.empresa_id_empresa_seq'::regclass);


--
-- Name: eventos id_evento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos ALTER COLUMN id_evento SET DEFAULT nextval('public.eventos_id_evento_seq'::regclass);


--
-- Name: programa id_programa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa ALTER COLUMN id_programa SET DEFAULT nextval('public.programa_id_programa_seq'::regclass);


--
-- Name: roles id_rol; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id_rol SET DEFAULT nextval('public.roles_id_rol_seq'::regclass);


--
-- Name: tipo_programa id_tipo_programa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_programa ALTER COLUMN id_tipo_programa SET DEFAULT nextval('public.tipo_programa_id_tipo_programa_seq'::regclass);


--
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_usuario_seq'::regclass);


--
-- Data for Name: administrador; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.administrador (id_administrador, nombre_administrador, correo_electronico, telefono, apellido_administrador, id_usuario) FROM stdin;
4	Juan	juan@example.com	987654321	P‚rez	2
5	JOSE COLOMBIO	b180022@unach.mx	9625216439	GONZALEZ PEREZ	8
\.


--
-- Data for Name: archivos_programa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.archivos_programa (nombre_archivo, ruta_archivo, id_programa, id_archivo_programa) FROM stdin;
\.


--
-- Data for Name: carrera; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carrera (id_carrera, nombre_carrera) FROM stdin;
1	Licenciatura en Software
2	Licenciatura en Contaduría
3	Licenciatura en Sistemas Computacionales
\.


--
-- Data for Name: empresa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.empresa (id_empresa, apellidos_responsable, correo_empresa, nombre_responsable, puesto_responsable, sexo_responsable, direccion_empresa, nombre_empresa, telefono_empresa) FROM stdin;
1	Diaz	LeageJusticie@gmail.com	Bruno	Gerente/Lider	Masculino	Huston Texas #2401 E.U.A 	Leage Justicie S.A de C.V	01-505-24-32
\.


--
-- Data for Name: estudiante; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudiante (matricula, apellido, nombre, correo_electronico, telefono, semestre, grupo, id_carrera, id_usuario) FROM stdin;
20230001	Gonz lez	Ana	ana@example.com	123456789	5	A	1	1
\.


--
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventos (id_evento, descripcion, fecha_fin, fecha_inicio, tipo_programa, titulo) FROM stdin;
1	Orientada a Todos los alumnos de 5to., 7mo., 8vo., 9no. semestre para informar sobre incios de tramites y registros a la pagina de aceurdo al tipo de programa que realizaran. Se Realizara la Platica en el Salon de conferencias Sergio Pimentel	2024-06-17 12:25:00	2024-06-17 11:30:00	Practicas 1, Practicas 2, Servicio Social y Residencia Profesional	Conferencia de Inicio y Fin de Programas
\.


--
-- Data for Name: programa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.programa (id_programa, fecha_inicio, fecha_fin, id_tipo_programa, matricula, estado_avance, total_horas, id_empresa, descripcion_proyecto, titulo_proyecto) FROM stdin;
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id_rol, nombre_rol) FROM stdin;
1	ROL_ADMIN
2	ROL_STUDENT
\.


--
-- Data for Name: tipo_programa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_programa (id_tipo_programa, nombre_tipo_programa, descripcion) FROM stdin;
3	Servicio Social	Requisito para graduaci¢n
4	Residencia Profesional	Proyecto final de carrera
1	Practica Profesional 1	Orientado a estudiantes de cuarto a¤o
2	Practica Profesional 2	Orientado a estudiantes de 6to a¤o
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, username, password, id_rol, administrador_id_administrador, estudiante_matricula) FROM stdin;
1	usr_ana	$2a$10$KPWKpfwsQuAMF00PZWoCueRZGCVr3u./Gccz4w3XHVrl6N3FHCRc.	2	\N	\N
2	usr_juan	$2a$10$tAWQ1LmjG5LYBLYV2P0v8..i47XVteRR/KPKUvzOppbU8WpGzQFpG	1	\N	\N
8	usr_pepe	$2a$10$8yoRhPfVOMHJHxWawyNTleRl0dmHlD0W1htcVVzKDoyVStj2c58oO	1	\N	\N
\.


--
-- Name: administrador_id_administrador_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.administrador_id_administrador_seq', 5, true);


--
-- Name: archivos_programa_id_archivo_programa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.archivos_programa_id_archivo_programa_seq', 1, false);


--
-- Name: carrera_id_carrera_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.carrera_id_carrera_seq', 3, true);


--
-- Name: empresa_id_empresa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.empresa_id_empresa_seq', 1, true);


--
-- Name: eventos_id_evento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_id_evento_seq', 1, true);


--
-- Name: programa_id_programa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programa_id_programa_seq', 1, false);


--
-- Name: roles_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_rol_seq', 1, false);


--
-- Name: tipo_programa_id_tipo_programa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tipo_programa_id_tipo_programa_seq', 4, true);


--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_usuario_seq', 8, true);


--
-- Name: administrador administrador_correo_electronico_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_correo_electronico_key UNIQUE (correo_electronico);


--
-- Name: administrador administrador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_pkey PRIMARY KEY (id_administrador);


--
-- Name: carrera carrera_nombre_carrera_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carrera
    ADD CONSTRAINT carrera_nombre_carrera_key UNIQUE (nombre_carrera);


--
-- Name: carrera carrera_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carrera
    ADD CONSTRAINT carrera_pkey PRIMARY KEY (id_carrera);


--
-- Name: empresa empresa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empresa
    ADD CONSTRAINT empresa_pkey PRIMARY KEY (id_empresa);


--
-- Name: estudiante estudiante_correo_electronico_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_correo_electronico_key UNIQUE (correo_electronico);


--
-- Name: estudiante estudiante_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_pkey PRIMARY KEY (matricula);


--
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (id_evento);


--
-- Name: programa programa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa
    ADD CONSTRAINT programa_pkey PRIMARY KEY (id_programa);


--
-- Name: roles roles_nombre_rol_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_nombre_rol_key UNIQUE (nombre_rol);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id_rol);


--
-- Name: tipo_programa tipo_programa_nombre_tipo_programa_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_programa
    ADD CONSTRAINT tipo_programa_nombre_tipo_programa_key UNIQUE (nombre_tipo_programa);


--
-- Name: tipo_programa tipo_programa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_programa
    ADD CONSTRAINT tipo_programa_pkey PRIMARY KEY (id_tipo_programa);


--
-- Name: usuarios usuarios_nombre_usuario_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_nombre_usuario_key UNIQUE (username);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: archivos_programa archivos_programa_id_programa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.archivos_programa
    ADD CONSTRAINT archivos_programa_id_programa_fkey FOREIGN KEY (id_programa) REFERENCES public.programa(id_programa) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: estudiante estudiante_id_carrera_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT estudiante_id_carrera_fkey FOREIGN KEY (id_carrera) REFERENCES public.carrera(id_carrera) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: programa fk7pbkv77c3fa9w56nn7vndxd5j; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa
    ADD CONSTRAINT fk7pbkv77c3fa9w56nn7vndxd5j FOREIGN KEY (matricula) REFERENCES public.estudiante(matricula);


--
-- Name: administrador fk7x7h59a641xgeorwcx9f67xo5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT fk7x7h59a641xgeorwcx9f67xo5 FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id);


--
-- Name: archivos_programa fk_archivos_programa; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.archivos_programa
    ADD CONSTRAINT fk_archivos_programa FOREIGN KEY (id_programa) REFERENCES public.programa(id_programa) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: programa fka0pyjmmxx9md67i2qby8ab0d5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa
    ADD CONSTRAINT fka0pyjmmxx9md67i2qby8ab0d5 FOREIGN KEY (id_empresa) REFERENCES public.empresa(id_empresa);


--
-- Name: estudiante fkglus7iu0lqodtjbbu8yr2nnpo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudiante
    ADD CONSTRAINT fkglus7iu0lqodtjbbu8yr2nnpo FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id);


--
-- Name: programa programa_id_tipo_programa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa
    ADD CONSTRAINT programa_id_tipo_programa_fkey FOREIGN KEY (id_tipo_programa) REFERENCES public.tipo_programa(id_tipo_programa) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: usuarios usuarios_id_rol_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_rol_fkey FOREIGN KEY (id_rol) REFERENCES public.roles(id_rol) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

