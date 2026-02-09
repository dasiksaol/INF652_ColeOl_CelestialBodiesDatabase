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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type character varying(40) NOT NULL,
    distance_from_earth numeric NOT NULL,
    description text,
    has_life boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(80) NOT NULL,
    planet_id integer NOT NULL,
    launch_year integer NOT NULL,
    success boolean NOT NULL
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    is_visible boolean NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    is_spherical boolean NOT NULL,
    mass numeric NOT NULL,
    number_of_moons integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    age_in_millions_of_year integer NOT NULL,
    is_variable boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Galaxy_1', 'Spiral', 1000, 'Basic galaxy', false);
INSERT INTO public.galaxy VALUES (2, 'Galaxy_2', 'Spiral', 1230, 'Not so Basic galaxy', false);
INSERT INTO public.galaxy VALUES (3, 'Galaxy_3', 'Dwarf', 300, 'Very Small', false);
INSERT INTO public.galaxy VALUES (4, 'Galaxy_4', 'Irregular', 3000.30, '', false);
INSERT INTO public.galaxy VALUES (5, 'Galaxy_5', 'Spiral', 5200.30, 'Large Spiral', false);
INSERT INTO public.galaxy VALUES (6, 'Galaxy_6', 'Elliptic', 2650.83, 'Far Away', false);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Mission_1', 1, 2001, true);
INSERT INTO public.mission VALUES (2, 'Mission_2', 4, 2008, false);
INSERT INTO public.mission VALUES (3, 'Mission_3', 7, 2015, true);
INSERT INTO public.mission VALUES (4, 'Mission_4', 10, 2020, true);
INSERT INTO public.mission VALUES (5, 'Mission_5', 12, 2023, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon_1', 1, 'Moon of Planet_1', true);
INSERT INTO public.moon VALUES (2, 'Moon_2', 1, 'Moon of Planet_1', false);
INSERT INTO public.moon VALUES (3, 'Moon_3', 2, 'Moon of Planet_2', true);
INSERT INTO public.moon VALUES (4, 'Moon_4', 2, 'Moon of Planet_2', false);
INSERT INTO public.moon VALUES (5, 'Moon_5', 3, 'Moon of Planet_3', true);
INSERT INTO public.moon VALUES (6, 'Moon_6', 3, 'Moon of Planet_3', false);
INSERT INTO public.moon VALUES (7, 'Moon_7', 4, 'Moon of Planet_4', true);
INSERT INTO public.moon VALUES (8, 'Moon_8', 4, 'Moon of Planet_4', false);
INSERT INTO public.moon VALUES (9, 'Moon_9', 5, 'Moon of Planet_5', true);
INSERT INTO public.moon VALUES (10, 'Moon_10', 5, 'Moon of Planet_5', false);
INSERT INTO public.moon VALUES (11, 'Moon_11', 6, 'Moon of Planet_6', true);
INSERT INTO public.moon VALUES (12, 'Moon_12', 6, 'Moon of Planet_6', false);
INSERT INTO public.moon VALUES (13, 'Moon_13', 7, 'Moon of Planet_7', true);
INSERT INTO public.moon VALUES (14, 'Moon_14', 7, 'Moon of Planet_7', false);
INSERT INTO public.moon VALUES (15, 'Moon_15', 8, 'Moon of Planet_8', true);
INSERT INTO public.moon VALUES (16, 'Moon_16', 8, 'Moon of Planet_8', false);
INSERT INTO public.moon VALUES (17, 'Moon_17', 9, 'Moon of Planet_9', true);
INSERT INTO public.moon VALUES (18, 'Moon_18', 9, 'Moon of Planet_9', false);
INSERT INTO public.moon VALUES (19, 'Moon_19', 10, 'Moon of Planet_10', true);
INSERT INTO public.moon VALUES (20, 'Moon_20', 10, 'Moon of Planet_10', false);
INSERT INTO public.moon VALUES (21, 'Moon_21', 11, 'Moon of Planet_11', true);
INSERT INTO public.moon VALUES (22, 'Moon_22', 11, 'Moon of Planet_11', false);
INSERT INTO public.moon VALUES (23, 'Moon_23', 12, 'Moon of Planet_12', true);
INSERT INTO public.moon VALUES (24, 'Moon_24', 12, 'Moon of Planet_12', false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planet_1', 1, 'Terrestrial', true, 1.00, 2);
INSERT INTO public.planet VALUES (2, 'Planet_2', 1, 'Gas Giant', true, 317.80, 2);
INSERT INTO public.planet VALUES (3, 'Planet_3', 2, 'Terrestrial', true, 0.80, 2);
INSERT INTO public.planet VALUES (4, 'Planet_4', 2, 'Ice Giant', true, 14.50, 2);
INSERT INTO public.planet VALUES (5, 'Planet_5', 3, 'Terrestrial', true, 1.20, 2);
INSERT INTO public.planet VALUES (6, 'Planet_6', 3, 'Gas Giant', true, 95.20, 2);
INSERT INTO public.planet VALUES (7, 'Planet_7', 4, 'Terrestrial', true, 0.60, 2);
INSERT INTO public.planet VALUES (8, 'Planet_8', 4, 'Gas Giant', true, 120.00, 2);
INSERT INTO public.planet VALUES (9, 'Planet_9', 5, 'Terrestrial', true, 1.80, 2);
INSERT INTO public.planet VALUES (10, 'Planet_10', 5, 'Ice Giant', true, 17.00, 2);
INSERT INTO public.planet VALUES (11, 'Planet_11', 6, 'Terrestrial', true, 0.90, 2);
INSERT INTO public.planet VALUES (12, 'Planet_12', 6, 'Gas Giant', true, 200.00, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star_1', 1, 'G-type', 4600, false);
INSERT INTO public.star VALUES (2, 'Star_2', 2, 'K-type', 5100, false);
INSERT INTO public.star VALUES (3, 'Star_3', 3, 'M-type', 1200, true);
INSERT INTO public.star VALUES (4, 'Star_4', 4, 'F-type', 3000, false);
INSERT INTO public.star VALUES (5, 'Star_5', 5, 'Red Dwarf', 800, true);
INSERT INTO public.star VALUES (6, 'Star_6', 6, 'Giant', 7000, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: mission mission_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

