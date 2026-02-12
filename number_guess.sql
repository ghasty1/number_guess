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
    user_id integer NOT NULL,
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
-- Name: number_guess_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.number_guess_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.number_guess_user_id_seq OWNER TO freecodecamp;

--
-- Name: number_guess_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.number_guess_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.number_guess_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (4, 21, 10);
INSERT INTO public.games VALUES (5, 35, 384);
INSERT INTO public.games VALUES (6, 35, 936);
INSERT INTO public.games VALUES (7, 36, 609);
INSERT INTO public.games VALUES (8, 36, 542);
INSERT INTO public.games VALUES (9, 35, 523);
INSERT INTO public.games VALUES (10, 35, 517);
INSERT INTO public.games VALUES (11, 35, 177);
INSERT INTO public.games VALUES (12, 37, 297);
INSERT INTO public.games VALUES (13, 37, 80);
INSERT INTO public.games VALUES (14, 38, 596);
INSERT INTO public.games VALUES (15, 38, 109);
INSERT INTO public.games VALUES (16, 37, 853);
INSERT INTO public.games VALUES (17, 37, 653);
INSERT INTO public.games VALUES (18, 37, 309);
INSERT INTO public.games VALUES (19, 39, 332);
INSERT INTO public.games VALUES (20, 39, 117);
INSERT INTO public.games VALUES (21, 40, 371);
INSERT INTO public.games VALUES (22, 40, 907);
INSERT INTO public.games VALUES (23, 39, 282);
INSERT INTO public.games VALUES (24, 39, 67);
INSERT INTO public.games VALUES (25, 39, 83);
INSERT INTO public.games VALUES (26, 21, 11);
INSERT INTO public.games VALUES (27, 41, 312);
INSERT INTO public.games VALUES (28, 41, 565);
INSERT INTO public.games VALUES (29, 42, 671);
INSERT INTO public.games VALUES (30, 42, 835);
INSERT INTO public.games VALUES (31, 41, 119);
INSERT INTO public.games VALUES (32, 41, 822);
INSERT INTO public.games VALUES (33, 41, 737);
INSERT INTO public.games VALUES (34, 43, 530);
INSERT INTO public.games VALUES (35, 43, 973);
INSERT INTO public.games VALUES (36, 44, 3);
INSERT INTO public.games VALUES (37, 44, 781);
INSERT INTO public.games VALUES (38, 43, 638);
INSERT INTO public.games VALUES (39, 43, 260);
INSERT INTO public.games VALUES (40, 43, 784);
INSERT INTO public.games VALUES (41, 45, 543);
INSERT INTO public.games VALUES (42, 45, 640);
INSERT INTO public.games VALUES (43, 46, 522);
INSERT INTO public.games VALUES (44, 46, 670);
INSERT INTO public.games VALUES (45, 45, 76);
INSERT INTO public.games VALUES (46, 45, 971);
INSERT INTO public.games VALUES (47, 45, 442);
INSERT INTO public.games VALUES (48, 21, 13);
INSERT INTO public.games VALUES (49, 47, 96);
INSERT INTO public.games VALUES (50, 47, 298);
INSERT INTO public.games VALUES (51, 48, 367);
INSERT INTO public.games VALUES (52, 48, 550);
INSERT INTO public.games VALUES (53, 47, 361);
INSERT INTO public.games VALUES (54, 47, 386);
INSERT INTO public.games VALUES (55, 47, 199);
INSERT INTO public.games VALUES (56, 21, 16);
INSERT INTO public.games VALUES (57, 49, 324);
INSERT INTO public.games VALUES (58, 49, 5);
INSERT INTO public.games VALUES (59, 50, 544);
INSERT INTO public.games VALUES (60, 50, 399);
INSERT INTO public.games VALUES (61, 49, 130);
INSERT INTO public.games VALUES (62, 49, 733);
INSERT INTO public.games VALUES (63, 49, 861);
INSERT INTO public.games VALUES (64, 30, 7);
INSERT INTO public.games VALUES (65, 51, 922);
INSERT INTO public.games VALUES (66, 51, 269);
INSERT INTO public.games VALUES (67, 52, 134);
INSERT INTO public.games VALUES (68, 52, 116);
INSERT INTO public.games VALUES (69, 51, 732);
INSERT INTO public.games VALUES (70, 51, 173);
INSERT INTO public.games VALUES (71, 51, 91);
INSERT INTO public.games VALUES (72, 21, 9);
INSERT INTO public.games VALUES (73, 53, 641);
INSERT INTO public.games VALUES (74, 53, 135);
INSERT INTO public.games VALUES (75, 54, 64);
INSERT INTO public.games VALUES (76, 54, 742);
INSERT INTO public.games VALUES (77, 53, 647);
INSERT INTO public.games VALUES (78, 53, 714);
INSERT INTO public.games VALUES (79, 53, 105);
INSERT INTO public.games VALUES (80, 55, 955);
INSERT INTO public.games VALUES (81, 55, 518);
INSERT INTO public.games VALUES (82, 56, 526);
INSERT INTO public.games VALUES (83, 56, 609);
INSERT INTO public.games VALUES (84, 55, 342);
INSERT INTO public.games VALUES (85, 55, 277);
INSERT INTO public.games VALUES (86, 55, 154);
INSERT INTO public.games VALUES (87, 57, 529);
INSERT INTO public.games VALUES (88, 57, 184);
INSERT INTO public.games VALUES (89, 58, 248);
INSERT INTO public.games VALUES (90, 58, 828);
INSERT INTO public.games VALUES (91, 57, 505);
INSERT INTO public.games VALUES (92, 57, 172);
INSERT INTO public.games VALUES (93, 57, 863);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (21, 'Robert');
INSERT INTO public.users VALUES (22, 'user_1770917585851');
INSERT INTO public.users VALUES (23, 'user_1770917585850');
INSERT INTO public.users VALUES (24, 'user_1770917595681');
INSERT INTO public.users VALUES (25, 'user_1770917595680');
INSERT INTO public.users VALUES (26, 'user_1770918891814');
INSERT INTO public.users VALUES (27, 'user_1770918891813');
INSERT INTO public.users VALUES (28, 'user_1770918975649');
INSERT INTO public.users VALUES (29, 'user_1770918975648');
INSERT INTO public.users VALUES (30, 'Lizzy');
INSERT INTO public.users VALUES (31, 'user_1770918996130');
INSERT INTO public.users VALUES (32, 'user_1770918996129');
INSERT INTO public.users VALUES (33, 'user_1770922005204');
INSERT INTO public.users VALUES (34, 'user_1770922005203');
INSERT INTO public.users VALUES (35, 'user_1770922136271');
INSERT INTO public.users VALUES (36, 'user_1770922136270');
INSERT INTO public.users VALUES (37, 'user_1770922339956');
INSERT INTO public.users VALUES (38, 'user_1770922339955');
INSERT INTO public.users VALUES (39, 'user_1770922459347');
INSERT INTO public.users VALUES (40, 'user_1770922459346');
INSERT INTO public.users VALUES (41, 'user_1770922545151');
INSERT INTO public.users VALUES (42, 'user_1770922545150');
INSERT INTO public.users VALUES (43, 'user_1770922566208');
INSERT INTO public.users VALUES (44, 'user_1770922566207');
INSERT INTO public.users VALUES (45, 'user_1770922851837');
INSERT INTO public.users VALUES (46, 'user_1770922851836');
INSERT INTO public.users VALUES (47, 'user_1770922908725');
INSERT INTO public.users VALUES (48, 'user_1770922908724');
INSERT INTO public.users VALUES (49, 'user_1770923167044');
INSERT INTO public.users VALUES (50, 'user_1770923167043');
INSERT INTO public.users VALUES (51, 'user_1770923526830');
INSERT INTO public.users VALUES (52, 'user_1770923526829');
INSERT INTO public.users VALUES (53, 'user_1770923795318');
INSERT INTO public.users VALUES (54, 'user_1770923795317');
INSERT INTO public.users VALUES (55, 'user_1770923869703');
INSERT INTO public.users VALUES (56, 'user_1770923869702');
INSERT INTO public.users VALUES (57, 'user_1770923938277');
INSERT INTO public.users VALUES (58, 'user_1770923938276');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 93, true);


--
-- Name: number_guess_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.number_guess_user_id_seq', 58, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users number_guess_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT number_guess_pkey PRIMARY KEY (user_id);


--
-- Name: users number_guess_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT number_guess_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: games games_user_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey1 FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

