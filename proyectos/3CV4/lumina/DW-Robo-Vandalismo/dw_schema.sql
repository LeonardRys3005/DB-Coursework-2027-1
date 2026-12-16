--
-- PostgreSQL database dump
--

\restrict g2I2OZnTXOfoUHhsa35W2Xr40AsYyIyBEqoYqj8p6UhvzIloVmYHdISQzLsBL0Q

-- Dumped from database version 18.7 (Debian 18.7-1.pgdg13+5)
-- Dumped by pg_dump version 18.7 (Debian 18.7-1.pgdg13+5)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;docker exec -t dw_robos_pg psql -U postgres -d dw_robo -c
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: dw; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA dw;


ALTER SCHEMA dw OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dim_empresa; Type: TABLE; Schema: dw; Owner: postgres
--

CREATE TABLE dw.dim_empresa (
    empresa_sk bigint NOT NULL,
    siglas character varying(20) NOT NULL,
    nombre_empresa character varying(180) NOT NULL
);


ALTER TABLE dw.dim_empresa OWNER TO postgres;

--
-- Name: dim_empresa_empresa_sk_seq; Type: SEQUENCE; Schema: dw; Owner: postgres
--

ALTER TABLE dw.dim_empresa ALTER COLUMN empresa_sk ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_empresa_empresa_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_fecha; Type: TABLE; Schema: dw; Owner: postgres
--

CREATE TABLE dw.dim_fecha (
    fecha_id integer NOT NULL,
    fecha_real date NOT NULL,
    anio smallint NOT NULL,
    trimestre smallint NOT NULL,
    mes smallint NOT NULL,
    nombre_mes character varying(20) NOT NULL,
    dia_semana character varying(15) NOT NULL,
    es_fin_semana boolean NOT NULL
);


ALTER TABLE dw.dim_fecha OWNER TO postgres;

--
-- Name: dim_incidente; Type: TABLE; Schema: dw; Owner: postgres
--

CREATE TABLE dw.dim_incidente (
    incidente_sk bigint NOT NULL,
    categoria character varying(80) NOT NULL,
    tipo character varying(120) NOT NULL,
    se_denuncio character varying(20) NOT NULL
);


ALTER TABLE dw.dim_incidente OWNER TO postgres;

--
-- Name: dim_incidente_incidente_sk_seq; Type: SEQUENCE; Schema: dw; Owner: postgres
--

ALTER TABLE dw.dim_incidente ALTER COLUMN incidente_sk ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_incidente_incidente_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_ubicacion; Type: TABLE; Schema: dw; Owner: postgres
--

CREATE TABLE dw.dim_ubicacion (
    ubicacion_sk bigint NOT NULL,
    cve_ent character varying(10),
    entidad_federativa character varying(100) NOT NULL,
    cve_mun character varying(10),
    municipio character varying(150) NOT NULL,
    linea character varying(50) NOT NULL,
    placa_km character varying(50) NOT NULL
);


ALTER TABLE dw.dim_ubicacion OWNER TO postgres;

--
-- Name: dim_ubicacion_ubicacion_sk_seq; Type: SEQUENCE; Schema: dw; Owner: postgres
--

ALTER TABLE dw.dim_ubicacion ALTER COLUMN ubicacion_sk ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.dim_ubicacion_ubicacion_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: fact_robo_vandalismo; Type: TABLE; Schema: dw; Owner: postgres
--

CREATE TABLE dw.fact_robo_vandalismo (
    evento_sk bigint NOT NULL,
    fecha_id integer NOT NULL,
    ubicacion_sk bigint NOT NULL,
    empresa_sk bigint NOT NULL,
    incidente_sk bigint NOT NULL,
    id_fila_origen character varying(64) NOT NULL,
    num_reportes integer DEFAULT 1 NOT NULL
);


ALTER TABLE dw.fact_robo_vandalismo OWNER TO postgres;

--
-- Name: fact_robo_vandalismo_evento_sk_seq; Type: SEQUENCE; Schema: dw; Owner: postgres
--

ALTER TABLE dw.fact_robo_vandalismo ALTER COLUMN evento_sk ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME dw.fact_robo_vandalismo_evento_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_empresa dim_empresa_pkey; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_empresa
    ADD CONSTRAINT dim_empresa_pkey PRIMARY KEY (empresa_sk);


--
-- Name: dim_empresa dim_empresa_siglas_key; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_empresa
    ADD CONSTRAINT dim_empresa_siglas_key UNIQUE (siglas);


--
-- Name: dim_fecha dim_fecha_fecha_real_key; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_fecha
    ADD CONSTRAINT dim_fecha_fecha_real_key UNIQUE (fecha_real);


--
-- Name: dim_fecha dim_fecha_pkey; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_fecha
    ADD CONSTRAINT dim_fecha_pkey PRIMARY KEY (fecha_id);


--
-- Name: dim_incidente dim_incidente_pkey; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_incidente
    ADD CONSTRAINT dim_incidente_pkey PRIMARY KEY (incidente_sk);


--
-- Name: dim_ubicacion dim_ubicacion_pkey; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_ubicacion
    ADD CONSTRAINT dim_ubicacion_pkey PRIMARY KEY (ubicacion_sk);


--
-- Name: fact_robo_vandalismo fact_robo_vandalismo_pkey; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT fact_robo_vandalismo_pkey PRIMARY KEY (evento_sk);


--
-- Name: dim_incidente uq_dw_dim_incidente_cat_tipo_den; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_incidente
    ADD CONSTRAINT uq_dw_dim_incidente_cat_tipo_den UNIQUE (categoria, tipo, se_denuncio);


--
-- Name: dim_ubicacion uq_dw_dim_ubicacion_geo_via; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.dim_ubicacion
    ADD CONSTRAINT uq_dw_dim_ubicacion_geo_via UNIQUE (entidad_federativa, municipio, linea, placa_km);


--
-- Name: fact_robo_vandalismo uq_dw_fact_robo_vandalismo_origen; Type: CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT uq_dw_fact_robo_vandalismo_origen UNIQUE (id_fila_origen);


--
-- Name: idx_fact_rv_empresa; Type: INDEX; Schema: dw; Owner: postgres
--

CREATE INDEX idx_fact_rv_empresa ON dw.fact_robo_vandalismo USING btree (empresa_sk);


--
-- Name: idx_fact_rv_fecha; Type: INDEX; Schema: dw; Owner: postgres
--

CREATE INDEX idx_fact_rv_fecha ON dw.fact_robo_vandalismo USING btree (fecha_id);


--
-- Name: idx_fact_rv_incidente; Type: INDEX; Schema: dw; Owner: postgres
--

CREATE INDEX idx_fact_rv_incidente ON dw.fact_robo_vandalismo USING btree (incidente_sk);


--
-- Name: idx_fact_rv_ubicacion; Type: INDEX; Schema: dw; Owner: postgres
--

CREATE INDEX idx_fact_rv_ubicacion ON dw.fact_robo_vandalismo USING btree (ubicacion_sk);


--
-- Name: fact_robo_vandalismo fact_robo_vandalismo_empresa_sk_fkey; Type: FK CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT fact_robo_vandalismo_empresa_sk_fkey FOREIGN KEY (empresa_sk) REFERENCES dw.dim_empresa(empresa_sk);


--
-- Name: fact_robo_vandalismo fact_robo_vandalismo_fecha_id_fkey; Type: FK CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT fact_robo_vandalismo_fecha_id_fkey FOREIGN KEY (fecha_id) REFERENCES dw.dim_fecha(fecha_id);


--
-- Name: fact_robo_vandalismo fact_robo_vandalismo_incidente_sk_fkey; Type: FK CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT fact_robo_vandalismo_incidente_sk_fkey FOREIGN KEY (incidente_sk) REFERENCES dw.dim_incidente(incidente_sk);


--
-- Name: fact_robo_vandalismo fact_robo_vandalismo_ubicacion_sk_fkey; Type: FK CONSTRAINT; Schema: dw; Owner: postgres
--

ALTER TABLE ONLY dw.fact_robo_vandalismo
    ADD CONSTRAINT fact_robo_vandalismo_ubicacion_sk_fkey FOREIGN KEY (ubicacion_sk) REFERENCES dw.dim_ubicacion(ubicacion_sk);


--
-- PostgreSQL database dump complete
--

\unrestrict g2I2OZnTXOfoUHhsa35W2Xr40AsYyIyBEqoYqj8p6UhvzIloVmYHdISQzLsBL0Q

