--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 53);
INSERT INTO public.games VALUES (2, 1, 986);
INSERT INTO public.games VALUES (3, 2, 53);
INSERT INTO public.games VALUES (4, 2, 286);
INSERT INTO public.games VALUES (5, 1, 176);
INSERT INTO public.games VALUES (6, 1, 60);
INSERT INTO public.games VALUES (7, 1, 901);
INSERT INTO public.games VALUES (8, 5, 645);
INSERT INTO public.games VALUES (9, 5, 550);
INSERT INTO public.games VALUES (10, 6, 520);
INSERT INTO public.games VALUES (11, 6, 799);
INSERT INTO public.games VALUES (12, 5, 720);
INSERT INTO public.games VALUES (13, 5, 771);
INSERT INTO public.games VALUES (14, 5, 349);
INSERT INTO public.games VALUES (15, 7, 720);
INSERT INTO public.games VALUES (16, 7, 8);
INSERT INTO public.games VALUES (17, 8, 336);
INSERT INTO public.games VALUES (18, 8, 620);
INSERT INTO public.games VALUES (19, 7, 639);
INSERT INTO public.games VALUES (20, 7, 390);
INSERT INTO public.games VALUES (21, 7, 955);
INSERT INTO public.games VALUES (22, 9, 922);
INSERT INTO public.games VALUES (23, 9, 478);
INSERT INTO public.games VALUES (24, 10, 581);
INSERT INTO public.games VALUES (25, 10, 36);
INSERT INTO public.games VALUES (26, 9, 261);
INSERT INTO public.games VALUES (27, 9, 844);
INSERT INTO public.games VALUES (28, 9, 277);
INSERT INTO public.games VALUES (29, 11, 79);
INSERT INTO public.games VALUES (30, 11, 82);
INSERT INTO public.games VALUES (31, 12, 730);
INSERT INTO public.games VALUES (32, 12, 315);
INSERT INTO public.games VALUES (33, 11, 191);
INSERT INTO public.games VALUES (34, 11, 144);
INSERT INTO public.games VALUES (35, 11, 714);
INSERT INTO public.games VALUES (36, 13, 913);
INSERT INTO public.games VALUES (37, 13, 576);
INSERT INTO public.games VALUES (38, 14, 793);
INSERT INTO public.games VALUES (39, 14, 375);
INSERT INTO public.games VALUES (40, 13, 81);
INSERT INTO public.games VALUES (41, 13, 881);
INSERT INTO public.games VALUES (42, 13, 631);
INSERT INTO public.games VALUES (43, 15, 171);
INSERT INTO public.games VALUES (44, 15, 707);
INSERT INTO public.games VALUES (45, 16, 516);
INSERT INTO public.games VALUES (46, 16, 253);
INSERT INTO public.games VALUES (47, 15, 143);
INSERT INTO public.games VALUES (48, 15, 762);
INSERT INTO public.games VALUES (49, 15, 166);
INSERT INTO public.games VALUES (50, 17, 257);
INSERT INTO public.games VALUES (51, 17, 209);
INSERT INTO public.games VALUES (52, 18, 827);
INSERT INTO public.games VALUES (53, 18, 597);
INSERT INTO public.games VALUES (54, 17, 402);
INSERT INTO public.games VALUES (55, 17, 368);
INSERT INTO public.games VALUES (56, 17, 731);
INSERT INTO public.games VALUES (57, 19, 638);
INSERT INTO public.games VALUES (58, 19, 533);
INSERT INTO public.games VALUES (59, 20, 8);
INSERT INTO public.games VALUES (60, 20, 228);
INSERT INTO public.games VALUES (61, 19, 224);
INSERT INTO public.games VALUES (62, 19, 917);
INSERT INTO public.games VALUES (63, 19, 84);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1775474892966', 0, NULL);
INSERT INTO public.users VALUES (2, 'user_1775474892965', 0, NULL);
INSERT INTO public.users VALUES (3, 'user_1775474992836', 0, NULL);
INSERT INTO public.users VALUES (4, 'user_1775474992835', 0, NULL);
INSERT INTO public.users VALUES (5, 'user_1775475092695', 0, NULL);
INSERT INTO public.users VALUES (6, 'user_1775475092694', 0, NULL);
INSERT INTO public.users VALUES (7, 'user_1775475116006', 0, NULL);
INSERT INTO public.users VALUES (8, 'user_1775475116005', 0, NULL);
INSERT INTO public.users VALUES (9, 'user_1775475212580', 0, NULL);
INSERT INTO public.users VALUES (10, 'user_1775475212579', 0, NULL);
INSERT INTO public.users VALUES (11, 'user_1775475267466', 0, NULL);
INSERT INTO public.users VALUES (12, 'user_1775475267465', 0, NULL);
INSERT INTO public.users VALUES (13, 'user_1775475478992', 0, NULL);
INSERT INTO public.users VALUES (14, 'user_1775475478991', 0, NULL);
INSERT INTO public.users VALUES (15, 'user_1775475525678', 0, NULL);
INSERT INTO public.users VALUES (16, 'user_1775475525677', 0, NULL);
INSERT INTO public.users VALUES (17, 'user_1775475594323', 0, NULL);
INSERT INTO public.users VALUES (18, 'user_1775475594322', 0, NULL);
INSERT INTO public.users VALUES (19, 'user_1775475629133', 0, NULL);
INSERT INTO public.users VALUES (20, 'user_1775475629132', 0, NULL);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 63, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 20, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

