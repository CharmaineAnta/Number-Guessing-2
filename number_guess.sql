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
    username character varying(22) NOT NULL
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

INSERT INTO public.games VALUES (1, 13, 20);
INSERT INTO public.games VALUES (2, 16, 682);
INSERT INTO public.games VALUES (3, 16, 199);
INSERT INTO public.games VALUES (4, 17, 606);
INSERT INTO public.games VALUES (5, 17, 668);
INSERT INTO public.games VALUES (6, 16, 986);
INSERT INTO public.games VALUES (7, 16, 620);
INSERT INTO public.games VALUES (8, 16, 448);
INSERT INTO public.games VALUES (9, 18, 823);
INSERT INTO public.games VALUES (10, 18, 953);
INSERT INTO public.games VALUES (11, 19, 294);
INSERT INTO public.games VALUES (12, 19, 953);
INSERT INTO public.games VALUES (13, 18, 700);
INSERT INTO public.games VALUES (14, 18, 250);
INSERT INTO public.games VALUES (15, 18, 424);
INSERT INTO public.games VALUES (16, 20, 125);
INSERT INTO public.games VALUES (17, 20, 785);
INSERT INTO public.games VALUES (18, 21, 648);
INSERT INTO public.games VALUES (19, 21, 349);
INSERT INTO public.games VALUES (20, 20, 862);
INSERT INTO public.games VALUES (21, 20, 165);
INSERT INTO public.games VALUES (22, 20, 597);
INSERT INTO public.games VALUES (23, 22, 171);
INSERT INTO public.games VALUES (24, 22, 891);
INSERT INTO public.games VALUES (25, 23, 360);
INSERT INTO public.games VALUES (26, 23, 471);
INSERT INTO public.games VALUES (27, 22, 500);
INSERT INTO public.games VALUES (28, 22, 570);
INSERT INTO public.games VALUES (29, 22, 11);
INSERT INTO public.games VALUES (30, 24, 93);
INSERT INTO public.games VALUES (31, 24, 807);
INSERT INTO public.games VALUES (32, 25, 430);
INSERT INTO public.games VALUES (33, 25, 314);
INSERT INTO public.games VALUES (34, 24, 164);
INSERT INTO public.games VALUES (35, 24, 643);
INSERT INTO public.games VALUES (36, 24, 827);
INSERT INTO public.games VALUES (37, 26, 587);
INSERT INTO public.games VALUES (38, 26, 46);
INSERT INTO public.games VALUES (39, 27, 908);
INSERT INTO public.games VALUES (40, 27, 316);
INSERT INTO public.games VALUES (41, 26, 477);
INSERT INTO public.games VALUES (42, 26, 376);
INSERT INTO public.games VALUES (43, 26, 954);
INSERT INTO public.games VALUES (44, 28, 752);
INSERT INTO public.games VALUES (45, 28, 735);
INSERT INTO public.games VALUES (46, 29, 809);
INSERT INTO public.games VALUES (47, 29, 999);
INSERT INTO public.games VALUES (48, 28, 449);
INSERT INTO public.games VALUES (49, 28, 185);
INSERT INTO public.games VALUES (50, 28, 900);
INSERT INTO public.games VALUES (51, 30, 939);
INSERT INTO public.games VALUES (52, 30, 458);
INSERT INTO public.games VALUES (53, 31, 963);
INSERT INTO public.games VALUES (54, 31, 538);
INSERT INTO public.games VALUES (55, 30, 323);
INSERT INTO public.games VALUES (56, 30, 330);
INSERT INTO public.games VALUES (57, 30, 159);
INSERT INTO public.games VALUES (58, 34, 660);
INSERT INTO public.games VALUES (59, 34, 58);
INSERT INTO public.games VALUES (60, 35, 928);
INSERT INTO public.games VALUES (61, 35, 31);
INSERT INTO public.games VALUES (62, 34, 997);
INSERT INTO public.games VALUES (63, 34, 592);
INSERT INTO public.games VALUES (64, 34, 502);
INSERT INTO public.games VALUES (65, 36, 512);
INSERT INTO public.games VALUES (66, 36, 262);
INSERT INTO public.games VALUES (67, 37, 290);
INSERT INTO public.games VALUES (68, 37, 561);
INSERT INTO public.games VALUES (69, 36, 88);
INSERT INTO public.games VALUES (70, 36, 12);
INSERT INTO public.games VALUES (71, 36, 335);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, '');
INSERT INTO public.users VALUES (2, 'user_1754463935292');
INSERT INTO public.users VALUES (3, 'user_1754463935291');
INSERT INTO public.users VALUES (4, 'user_1754463948794');
INSERT INTO public.users VALUES (5, 'user_1754463948793');
INSERT INTO public.users VALUES (6, 'user_1754463978188');
INSERT INTO public.users VALUES (7, 'user_1754463978187');
INSERT INTO public.users VALUES (8, 'keabetswe');
INSERT INTO public.users VALUES (9, 'user_1754464750034');
INSERT INTO public.users VALUES (10, 'user_1754464750033');
INSERT INTO public.users VALUES (11, 'user_1754464842324');
INSERT INTO public.users VALUES (12, 'user_1754464842323');
INSERT INTO public.users VALUES (13, 'kea');
INSERT INTO public.users VALUES (14, 'user_1754464973849');
INSERT INTO public.users VALUES (15, 'user_1754464973848');
INSERT INTO public.users VALUES (16, 'user_1754465218345');
INSERT INTO public.users VALUES (17, 'user_1754465218344');
INSERT INTO public.users VALUES (18, 'user_1754465290427');
INSERT INTO public.users VALUES (19, 'user_1754465290426');
INSERT INTO public.users VALUES (20, 'user_1754465349059');
INSERT INTO public.users VALUES (21, 'user_1754465349058');
INSERT INTO public.users VALUES (22, 'user_1754465589450');
INSERT INTO public.users VALUES (23, 'user_1754465589449');
INSERT INTO public.users VALUES (24, 'user_1754465747681');
INSERT INTO public.users VALUES (25, 'user_1754465747680');
INSERT INTO public.users VALUES (26, 'user_1754466020117');
INSERT INTO public.users VALUES (27, 'user_1754466020116');
INSERT INTO public.users VALUES (28, 'user_1754466128521');
INSERT INTO public.users VALUES (29, 'user_1754466128520');
INSERT INTO public.users VALUES (30, 'user_1754466201443');
INSERT INTO public.users VALUES (31, 'user_1754466201442');
INSERT INTO public.users VALUES (32, 'user_1754466329180');
INSERT INTO public.users VALUES (33, 'user_1754466329179');
INSERT INTO public.users VALUES (34, 'user_1754466425394');
INSERT INTO public.users VALUES (35, 'user_1754466425393');
INSERT INTO public.users VALUES (36, 'user_1754467528244');
INSERT INTO public.users VALUES (37, 'user_1754467528243');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 71, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 37, true);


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

