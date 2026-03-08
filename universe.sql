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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    weight integer,
    doe numeric,
    des text,
    haslife boolean,
    issphere boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    weight integer,
    doe numeric,
    des text,
    haslife boolean,
    issphere boolean,
    fid integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_fid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_fid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_fid_seq OWNER TO freecodecamp;

--
-- Name: galaxy_fid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_fid_seq OWNED BY public.galaxy.fid;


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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    weight integer,
    doe numeric,
    des text,
    haslife boolean,
    issphere boolean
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
    fid integer,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    weight integer,
    doe numeric,
    des text,
    haslife boolean,
    issphere boolean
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
    fid integer,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    weight integer,
    doe numeric,
    des text,
    haslife boolean,
    issphere boolean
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy fid; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN fid SET DEFAULT nextval('public.galaxy_fid_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Hello', 159, 50, 10006, 'Heavy and consist of gold', false, true);
INSERT INTO public.asteroid VALUES (2, 'Hi', 900576, 77892, 5806, 'high velocity and has trajectory close to earth', false, false);
INSERT INTO public.asteroid VALUES (3, 'Bye', 10906, 1600, 90568, 'Heavy and consist of diamond', false, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 15, 13.6, 'Barred spiral galaxy containing the Solar System', true, true, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 123, 10.0, 'Nearest major spiral galaxy to the Milky Way', false, true, 2);
INSERT INTO public.galaxy VALUES (3, 'Sombrero Galaxy', 13000, 8, 12.8, 'Unusual galaxy with bright nucleus and large central bulge', false, true, 3);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 400, 160, 0.4, 'Grand-design spiral galaxy interacting with a companion galaxy', false, true, 4);
INSERT INTO public.galaxy VALUES (5, 'Triangulum Galaxy', 12000, 50, 12.0, 'Third largest member of the Local Group', false, true, 5);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13000, 24, 13.0, 'Supergiant elliptical galaxy with a central supermassive black hole', false, false, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Moon', 4500, 734, 4.5, 'Natural satellite of Earth', false, true);
INSERT INTO public.moon VALUES (2, 1, 'Phobos', 4500, 11, 4.5, 'Small irregular moon of Mars', false, false);
INSERT INTO public.moon VALUES (3, 1, 'Deimos', 4500, 12, 4.5, 'Outer moon of Mars', false, false);
INSERT INTO public.moon VALUES (4, 2, 'Io', 4500, 893, 4.5, 'Volcanically active moon', false, true);
INSERT INTO public.moon VALUES (5, 2, 'Europa', 4500, 480, 4.5, 'Icy moon with subsurface ocean', false, true);
INSERT INTO public.moon VALUES (6, 2, 'Ganymede', 4500, 1480, 4.5, 'Largest moon in solar system', false, true);
INSERT INTO public.moon VALUES (7, 2, 'Callisto', 4500, 1075, 4.5, 'Heavily cratered icy moon', false, true);
INSERT INTO public.moon VALUES (8, 3, 'Titan', 4500, 1345, 4.5, 'Moon with thick nitrogen atmosphere', false, true);
INSERT INTO public.moon VALUES (9, 3, 'Enceladus', 4500, 108, 4.5, 'Icy moon with water geysers', false, true);
INSERT INTO public.moon VALUES (10, 3, 'Rhea', 4500, 764, 4.5, 'Second largest moon of Saturn', false, true);
INSERT INTO public.moon VALUES (11, 3, 'Iapetus', 4500, 806, 4.5, 'Two-toned moon of Saturn', false, true);
INSERT INTO public.moon VALUES (12, 4, 'Miranda', 4500, 66, 4.5, 'Small moon with extreme cliffs', false, true);
INSERT INTO public.moon VALUES (13, 4, 'Ariel', 4500, 135, 4.5, 'Bright icy moon of Uranus', false, true);
INSERT INTO public.moon VALUES (14, 4, 'Umbriel', 4500, 117, 4.5, 'Dark icy moon of Uranus', false, true);
INSERT INTO public.moon VALUES (15, 4, 'Titania', 4500, 352, 4.5, 'Largest moon of Uranus', false, true);
INSERT INTO public.moon VALUES (16, 5, 'Triton', 4500, 2140, 4.5, 'Retrograde orbit moon of Neptune', false, true);
INSERT INTO public.moon VALUES (17, 5, 'Nereid', 4500, 31, 4.5, 'Highly eccentric orbit moon', false, false);
INSERT INTO public.moon VALUES (18, 6, 'Charon', 4500, 1586, 4.5, 'Largest moon of Pluto', false, true);
INSERT INTO public.moon VALUES (19, 6, 'Hydra', 4500, 48, 4.5, 'Small outer moon of Pluto', false, false);
INSERT INTO public.moon VALUES (20, 6, 'Nix', 4500, 45, 4.5, 'Irregular moon of Pluto system', false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercury', 4500, 330, 4.5, 'Small rocky planet closest to star', false, true);
INSERT INTO public.planet VALUES (2, 1, 'Venus', 4500, 4870, 4.5, 'Hot planet with thick atmosphere', false, true);
INSERT INTO public.planet VALUES (3, 1, 'Earth', 4500, 5970, 4.5, 'Planet with liquid water and life', true, true);
INSERT INTO public.planet VALUES (4, 1, 'Mars', 4500, 642, 4.5, 'Red planet with iron oxide surface', false, true);
INSERT INTO public.planet VALUES (5, 2, 'PlanetA', 3000, 5000, 3.0, 'Gas rich planet in outer orbit', false, true);
INSERT INTO public.planet VALUES (6, 2, 'PlanetB', 3100, 5200, 3.1, 'Rocky exoplanet with thin atmosphere', false, true);
INSERT INTO public.planet VALUES (7, 3, 'PlanetC', 6000, 10000, 6.0, 'Large gas giant with rings', false, true);
INSERT INTO public.planet VALUES (8, 3, 'PlanetD', 6200, 9000, 6.2, 'Cold ice giant far from star', false, true);
INSERT INTO public.planet VALUES (9, 4, 'PlanetE', 2000, 4000, 2.0, 'Dense rocky planet near star', false, true);
INSERT INTO public.planet VALUES (10, 4, 'PlanetF', 2100, 4200, 2.1, 'Ocean covered exoplanet', true, true);
INSERT INTO public.planet VALUES (11, 5, 'PlanetG', 5000, 7000, 5.0, 'Gas giant with many moons', false, true);
INSERT INTO public.planet VALUES (12, 6, 'PlanetH', 4800, 6500, 4.8, 'Rocky planet in habitable zone', true, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 4600, 1989000, 4.6, 'G-type main sequence star', false, true);
INSERT INTO public.star VALUES (2, 2, 'Sirius', 242, 402000, 0.24, 'Brightest star in night sky', false, true);
INSERT INTO public.star VALUES (3, 3, 'Betelgeuse', 10000, 12000000, 10.0, 'Red supergiant in Orion', false, true);
INSERT INTO public.star VALUES (4, 4, 'Proxima Centauri', 4500, 123000, 4.5, 'Closest known star to Sun', false, true);
INSERT INTO public.star VALUES (5, 5, 'Rigel', 8000, 2100000, 8.0, 'Blue supergiant star', false, true);
INSERT INTO public.star VALUES (6, 6, 'Vega', 455, 410000, 0.45, 'Bright star in Lyra', false, true);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_fid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_fid_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_des_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_des_key UNIQUE (des);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_des_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_des_key UNIQUE (des);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_des_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_des_key UNIQUE (des);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_des_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_des_key UNIQUE (des);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_des_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_des_key UNIQUE (des);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_fid; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_fid UNIQUE (fid);


--
-- Name: star unique_fid2; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_fid2 UNIQUE (fid);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_fid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_fid_fkey FOREIGN KEY (fid) REFERENCES public.star(fid);


--
-- Name: star star_fid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_fid_fkey FOREIGN KEY (fid) REFERENCES public.galaxy(fid);


--
-- PostgreSQL database dump complete
--

