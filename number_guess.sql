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

DROP DATABASE guessing_game;
--
-- Name: guessing_game; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE guessing_game WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE guessing_game OWNER TO freecodecamp;

\connect guessing_game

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
-- Name: game_sessions; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game_sessions (
    game_id integer NOT NULL,
    number_of_guesses integer NOT NULL,
    player_id integer NOT NULL
);


ALTER TABLE public.game_sessions OWNER TO freecodecamp;

--
-- Name: game_sessions_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.game_sessions_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.game_sessions_game_id_seq OWNER TO freecodecamp;

--
-- Name: game_sessions_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.game_sessions_game_id_seq OWNED BY public.game_sessions.game_id;


--
-- Name: players; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.players (
    player_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.players OWNER TO freecodecamp;

--
-- Name: players_player_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.players_player_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.players_player_id_seq OWNER TO freecodecamp;

--
-- Name: players_player_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.players_player_id_seq OWNED BY public.players.player_id;


--
-- Name: game_sessions game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_sessions ALTER COLUMN game_id SET DEFAULT nextval('public.game_sessions_game_id_seq'::regclass);


--
-- Name: players player_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players ALTER COLUMN player_id SET DEFAULT nextval('public.players_player_id_seq'::regclass);


--
-- Data for Name: game_sessions; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game_sessions VALUES (66, 989, 28);
INSERT INTO public.game_sessions VALUES (67, 279, 28);
INSERT INTO public.game_sessions VALUES (68, 915, 29);
INSERT INTO public.game_sessions VALUES (69, 347, 29);
INSERT INTO public.game_sessions VALUES (70, 167, 28);
INSERT INTO public.game_sessions VALUES (71, 480, 28);
INSERT INTO public.game_sessions VALUES (72, 21, 28);
INSERT INTO public.game_sessions VALUES (73, 3, 30);
INSERT INTO public.game_sessions VALUES (74, 254, 30);
INSERT INTO public.game_sessions VALUES (75, 559, 31);
INSERT INTO public.game_sessions VALUES (76, 43, 31);
INSERT INTO public.game_sessions VALUES (77, 125, 30);
INSERT INTO public.game_sessions VALUES (78, 720, 30);
INSERT INTO public.game_sessions VALUES (79, 241, 30);
INSERT INTO public.game_sessions VALUES (80, 596, 32);
INSERT INTO public.game_sessions VALUES (81, 784, 32);
INSERT INTO public.game_sessions VALUES (82, 422, 33);
INSERT INTO public.game_sessions VALUES (83, 690, 33);
INSERT INTO public.game_sessions VALUES (84, 46, 32);
INSERT INTO public.game_sessions VALUES (85, 36, 32);
INSERT INTO public.game_sessions VALUES (86, 290, 32);
INSERT INTO public.game_sessions VALUES (87, 166, 34);
INSERT INTO public.game_sessions VALUES (88, 714, 34);
INSERT INTO public.game_sessions VALUES (89, 606, 35);
INSERT INTO public.game_sessions VALUES (90, 470, 35);
INSERT INTO public.game_sessions VALUES (91, 519, 34);
INSERT INTO public.game_sessions VALUES (92, 40, 34);
INSERT INTO public.game_sessions VALUES (93, 925, 34);
INSERT INTO public.game_sessions VALUES (94, 209, 36);
INSERT INTO public.game_sessions VALUES (95, 40, 36);
INSERT INTO public.game_sessions VALUES (96, 704, 37);
INSERT INTO public.game_sessions VALUES (97, 947, 37);
INSERT INTO public.game_sessions VALUES (98, 873, 36);
INSERT INTO public.game_sessions VALUES (99, 888, 36);
INSERT INTO public.game_sessions VALUES (100, 37, 36);
INSERT INTO public.game_sessions VALUES (101, 950, 38);
INSERT INTO public.game_sessions VALUES (102, 711, 38);
INSERT INTO public.game_sessions VALUES (103, 448, 39);
INSERT INTO public.game_sessions VALUES (104, 210, 39);
INSERT INTO public.game_sessions VALUES (105, 701, 38);
INSERT INTO public.game_sessions VALUES (106, 707, 38);
INSERT INTO public.game_sessions VALUES (107, 338, 38);


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.players VALUES (28, 'user_1779184539513');
INSERT INTO public.players VALUES (29, 'user_1779184539512');
INSERT INTO public.players VALUES (30, 'user_1779184792390');
INSERT INTO public.players VALUES (31, 'user_1779184792389');
INSERT INTO public.players VALUES (32, 'user_1779185182078');
INSERT INTO public.players VALUES (33, 'user_1779185182077');
INSERT INTO public.players VALUES (34, 'user_1779186351469');
INSERT INTO public.players VALUES (35, 'user_1779186351468');
INSERT INTO public.players VALUES (36, 'user_1779187807527');
INSERT INTO public.players VALUES (37, 'user_1779187807526');
INSERT INTO public.players VALUES (38, 'user_1779187948595');
INSERT INTO public.players VALUES (39, 'user_1779187948594');


--
-- Name: game_sessions_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.game_sessions_game_id_seq', 107, true);


--
-- Name: players_player_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.players_player_id_seq', 39, true);


--
-- Name: game_sessions game_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_sessions
    ADD CONSTRAINT game_sessions_pkey PRIMARY KEY (game_id);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (player_id);


--
-- Name: game_sessions fk_game_sessions_player; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_sessions
    ADD CONSTRAINT fk_game_sessions_player FOREIGN KEY (player_id) REFERENCES public.players(player_id);


--
-- PostgreSQL database dump complete
--

