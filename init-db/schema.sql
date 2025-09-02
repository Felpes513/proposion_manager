--
-- PostgreSQL database dump
--

\restrict 7AcCQbFbF1fBTV36igZXxXfGwmxN8FhUErzc7M6I4bmddtH3sKFTbhUzaobCnqJ

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-02 02:53:04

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

--
-- TOC entry 2 (class 3079 OID 16391)
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- TOC entry 866 (class 1247 OID 16410)
-- Name: status_permissao_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.status_permissao_enum AS ENUM (
    'ATIVO',
    'INATIVO'
);


ALTER TYPE public.status_permissao_enum OWNER TO postgres;

--
-- TOC entry 863 (class 1247 OID 16403)
-- Name: status_user_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.status_user_enum AS ENUM (
    'ATIVO',
    'INATIVO',
    'BLOQUEADO'
);


ALTER TYPE public.status_user_enum OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 16459)
-- Name: perfil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.perfil (
    id_perfil uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    desc_perfil character varying(60) NOT NULL,
    status_perfil public.status_permissao_enum DEFAULT 'ATIVO'::public.status_permissao_enum NOT NULL,
    criado_por character varying(120),
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.perfil OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16506)
-- Name: perfil_user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.perfil_user (
    id_perfil uuid NOT NULL,
    id_user uuid NOT NULL,
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    criado_por character varying(120),
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.perfil_user OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16471)
-- Name: permissoes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permissoes (
    id_permissao uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    nome_permissao character varying(80) NOT NULL,
    desc_permissao text,
    processo_permissao character varying(120),
    status_permissao public.status_permissao_enum DEFAULT 'ATIVO'::public.status_permissao_enum NOT NULL,
    inclusao_permissao boolean DEFAULT false NOT NULL,
    consulta_permissao boolean DEFAULT true NOT NULL,
    delete_permissao boolean DEFAULT false NOT NULL,
    update_permissao boolean DEFAULT false NOT NULL,
    report_permissao boolean DEFAULT false NOT NULL,
    criado_por character varying(120),
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.permissoes OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16488)
-- Name: permissoes_perfil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permissoes_perfil (
    id_perfil uuid NOT NULL,
    id_permissao uuid NOT NULL,
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    criado_por character varying(120),
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.permissoes_perfil OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16443)
-- Name: recuperacao_senha; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recuperacao_senha (
    id_recuperacao uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_user uuid NOT NULL,
    hash_recuperacao character varying(255) NOT NULL,
    valor_utilizado boolean DEFAULT false NOT NULL,
    data_utilizacao timestamp with time zone,
    criado_por character varying(120),
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.recuperacao_senha OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16428)
-- Name: user_preferencia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_preferencia (
    id_preferencia uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    id_user uuid NOT NULL,
    tipo_preferencia character varying(80) NOT NULL,
    valor_preferencia text,
    criado_por character varying(120),
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.user_preferencia OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16415)
-- Name: user_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_usuario (
    id_user uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    telefone_user character varying(20),
    nome_user character varying(120) NOT NULL,
    email_user character varying(160) NOT NULL,
    senha_user character varying(255) NOT NULL,
    status_user public.status_user_enum DEFAULT 'ATIVO'::public.status_user_enum NOT NULL,
    date_cadastro timestamp with time zone DEFAULT now() NOT NULL,
    date_status timestamp with time zone,
    date_atualizacao timestamp with time zone,
    date_ult_login timestamp with time zone,
    url_avatar_user text,
    criado_por character varying(120),
    data_criacao timestamp with time zone DEFAULT now() NOT NULL,
    ip_atualizacao inet,
    atualizado_por character varying(120)
);


ALTER TABLE public.user_usuario OWNER TO postgres;

--
-- TOC entry 4817 (class 2606 OID 16470)
-- Name: perfil perfil_desc_perfil_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil
    ADD CONSTRAINT perfil_desc_perfil_key UNIQUE (desc_perfil);


--
-- TOC entry 4819 (class 2606 OID 16468)
-- Name: perfil perfil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil
    ADD CONSTRAINT perfil_pkey PRIMARY KEY (id_perfil);


--
-- TOC entry 4829 (class 2606 OID 16513)
-- Name: perfil_user perfil_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil_user
    ADD CONSTRAINT perfil_user_pkey PRIMARY KEY (id_perfil, id_user);


--
-- TOC entry 4821 (class 2606 OID 16487)
-- Name: permissoes permissoes_nome_permissao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissoes
    ADD CONSTRAINT permissoes_nome_permissao_key UNIQUE (nome_permissao);


--
-- TOC entry 4826 (class 2606 OID 16495)
-- Name: permissoes_perfil permissoes_perfil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissoes_perfil
    ADD CONSTRAINT permissoes_perfil_pkey PRIMARY KEY (id_perfil, id_permissao);


--
-- TOC entry 4823 (class 2606 OID 16485)
-- Name: permissoes permissoes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissoes
    ADD CONSTRAINT permissoes_pkey PRIMARY KEY (id_permissao);


--
-- TOC entry 4815 (class 2606 OID 16452)
-- Name: recuperacao_senha recuperacao_senha_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recuperacao_senha
    ADD CONSTRAINT recuperacao_senha_pkey PRIMARY KEY (id_recuperacao);


--
-- TOC entry 4812 (class 2606 OID 16436)
-- Name: user_preferencia user_preferencia_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_preferencia
    ADD CONSTRAINT user_preferencia_pkey PRIMARY KEY (id_preferencia);


--
-- TOC entry 4807 (class 2606 OID 16427)
-- Name: user_usuario user_usuario_email_user_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_usuario
    ADD CONSTRAINT user_usuario_email_user_key UNIQUE (email_user);


--
-- TOC entry 4809 (class 2606 OID 16425)
-- Name: user_usuario user_usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_usuario
    ADD CONSTRAINT user_usuario_pkey PRIMARY KEY (id_user);


--
-- TOC entry 4827 (class 1259 OID 16525)
-- Name: idx_perfil_user_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_perfil_user_user ON public.perfil_user USING btree (id_user);


--
-- TOC entry 4824 (class 1259 OID 16526)
-- Name: idx_permissoes_perfil_perfil; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_permissoes_perfil_perfil ON public.permissoes_perfil USING btree (id_perfil);


--
-- TOC entry 4813 (class 1259 OID 16458)
-- Name: idx_rec_senha_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rec_senha_user ON public.recuperacao_senha USING btree (id_user);


--
-- TOC entry 4805 (class 1259 OID 16524)
-- Name: idx_user_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_email ON public.user_usuario USING btree (email_user);


--
-- TOC entry 4810 (class 1259 OID 16442)
-- Name: idx_user_preferencia_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_preferencia_user ON public.user_preferencia USING btree (id_user);


--
-- TOC entry 4834 (class 2606 OID 16514)
-- Name: perfil_user perfil_user_id_perfil_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil_user
    ADD CONSTRAINT perfil_user_id_perfil_fkey FOREIGN KEY (id_perfil) REFERENCES public.perfil(id_perfil) ON DELETE CASCADE;


--
-- TOC entry 4835 (class 2606 OID 16519)
-- Name: perfil_user perfil_user_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil_user
    ADD CONSTRAINT perfil_user_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.user_usuario(id_user) ON DELETE CASCADE;


--
-- TOC entry 4832 (class 2606 OID 16496)
-- Name: permissoes_perfil permissoes_perfil_id_perfil_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissoes_perfil
    ADD CONSTRAINT permissoes_perfil_id_perfil_fkey FOREIGN KEY (id_perfil) REFERENCES public.perfil(id_perfil) ON DELETE CASCADE;


--
-- TOC entry 4833 (class 2606 OID 16501)
-- Name: permissoes_perfil permissoes_perfil_id_permissao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissoes_perfil
    ADD CONSTRAINT permissoes_perfil_id_permissao_fkey FOREIGN KEY (id_permissao) REFERENCES public.permissoes(id_permissao) ON DELETE CASCADE;


--
-- TOC entry 4831 (class 2606 OID 16453)
-- Name: recuperacao_senha recuperacao_senha_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recuperacao_senha
    ADD CONSTRAINT recuperacao_senha_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.user_usuario(id_user) ON DELETE CASCADE;


--
-- TOC entry 4830 (class 2606 OID 16437)
-- Name: user_preferencia user_preferencia_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_preferencia
    ADD CONSTRAINT user_preferencia_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.user_usuario(id_user) ON DELETE CASCADE;


--
-- TOC entry 4987 (class 0 OID 0)
-- Dependencies: 221
-- Name: TABLE perfil; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.perfil TO app_user;


--
-- TOC entry 4988 (class 0 OID 0)
-- Dependencies: 224
-- Name: TABLE perfil_user; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.perfil_user TO app_user;


--
-- TOC entry 4989 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE permissoes; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.permissoes TO app_user;


--
-- TOC entry 4990 (class 0 OID 0)
-- Dependencies: 223
-- Name: TABLE permissoes_perfil; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.permissoes_perfil TO app_user;


--
-- TOC entry 4991 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE recuperacao_senha; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.recuperacao_senha TO app_user;


--
-- TOC entry 4992 (class 0 OID 0)
-- Dependencies: 219
-- Name: TABLE user_preferencia; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.user_preferencia TO app_user;


--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 218
-- Name: TABLE user_usuario; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.user_usuario TO app_user;


--
-- TOC entry 2084 (class 826 OID 16390)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT,INSERT,DELETE,UPDATE ON TABLES TO app_user;


-- Completed on 2025-09-02 02:53:04

--
-- PostgreSQL database dump complete
--

\unrestrict 7AcCQbFbF1fBTV36igZXxXfGwmxN8FhUErzc7M6I4bmddtH3sKFTbhUzaobCnqJ

