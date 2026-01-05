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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    age_m_years numeric(7,1),
    distance_in_ly integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    age_m_years numeric(7,1),
    distance_in_ly integer,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    age_m_years numeric(4,1),
    distance_in_ly integer,
    has_life boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    age_m_years numeric(4,1),
    distance_in_ly integer,
    has_life boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    age_m_years numeric(4,1),
    distance_in_ly integer,
    has_life boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagittarius A*', 'Supermassive black hole at the center of the Milky Way', 13800.0, 0, 1);
INSERT INTO public.blackhole VALUES (2, 'M87*', 'Supermassive black hole in the Messier 87 galaxy', 14000.0, 55000000, 2);
INSERT INTO public.blackhole VALUES (3, 'Cygnus X-1', 'Stellar-mass black hole in a binary system', 6000.0, 6070, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 13600.0, 0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy', 10000.0, 2537000, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in the Local Group', 12000.0, 3000000, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaxy with a bright nucleus and large bulge', 13000.0, 29000000, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Interacting grand-design spiral galaxy', 14000.0, 23000000, false);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way', 13000.0, 163000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s natural satellite', 460.0, 0, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars inner moon', 460.0, 0, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars outer moon', 460.0, 0, false, 4);
INSERT INTO public.moon VALUES (4, 'Europa', 'Moon of Jupiter analog', 460.0, 0, false, 10);
INSERT INTO public.moon VALUES (5, 'Ganymede', 'Largest moon in Solar System analog', 460.0, 0, false, 10);
INSERT INTO public.moon VALUES (6, 'Callisto', 'Moon of Jupiter analog', 460.0, 0, false, 10);
INSERT INTO public.moon VALUES (7, 'Titan', 'Largest moon of Saturn analog', 460.0, 0, false, 11);
INSERT INTO public.moon VALUES (8, 'Enceladus', 'Icy moon of Saturn analog', 460.0, 0, false, 11);
INSERT INTO public.moon VALUES (9, 'Io', 'Volcanic moon of Jupiter analog', 460.0, 0, false, 12);
INSERT INTO public.moon VALUES (10, 'Rhea', 'Moon of Saturn analog', 460.0, 0, false, 12);
INSERT INTO public.moon VALUES (11, 'Triton', 'Moon of Neptune analog', 460.0, 0, false, 5);
INSERT INTO public.moon VALUES (12, 'Oberon', 'Moon of Uranus analog', 460.0, 0, false, 6);
INSERT INTO public.moon VALUES (13, 'Titania', 'Moon of Uranus analog', 460.0, 0, false, 6);
INSERT INTO public.moon VALUES (14, 'Miranda', 'Small moon of Uranus analog', 460.0, 0, false, 6);
INSERT INTO public.moon VALUES (15, 'Charon', 'Pluto’s largest moon analog', 460.0, 0, false, 7);
INSERT INTO public.moon VALUES (16, 'Nereid', 'Irregular moon of Neptune analog', 460.0, 0, false, 5);
INSERT INTO public.moon VALUES (17, 'Proteus', 'Neptune inner moon analog', 460.0, 0, false, 5);
INSERT INTO public.moon VALUES (18, 'Iapetus', 'Moon of Saturn analog', 460.0, 0, false, 11);
INSERT INTO public.moon VALUES (19, 'Pholus', 'Minor moon analog', 460.0, 0, false, 8);
INSERT INTO public.moon VALUES (20, 'Haumea I', 'Moon of dwarf planet analog', 460.0, 0, false, 9);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet in Solar System', 460.0, 0, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from Sun', 460.0, 0, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet', 460.0, 0, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', 460.0, 0, false, 1);
INSERT INTO public.planet VALUES (5, 'Proxima b', 'Exoplanet orbiting Proxima Centauri', 450.0, 4, false, 3);
INSERT INTO public.planet VALUES (6, 'Sirius b Planet', 'Hypothetical planet around Sirius', 242.0, 9, false, 2);
INSERT INTO public.planet VALUES (7, 'Andromeda I', 'Planet orbiting Alpha Andromedae', 60.0, 97, false, 4);
INSERT INTO public.planet VALUES (8, 'Triangulum Prime', 'Planet around Beta Trianguli', 300.0, 127, false, 5);
INSERT INTO public.planet VALUES (9, 'R136a1 b', 'Planet around massive star R136a1', 2.0, 163000, false, 6);
INSERT INTO public.planet VALUES (10, 'Earth 2', 'Another planet orbiting Sun', 460.0, 0, true, 1);
INSERT INTO public.planet VALUES (11, 'Mars 2', 'Second Mars-like planet', 460.0, 0, false, 1);
INSERT INTO public.planet VALUES (12, 'Venus 2', 'Second Venus-like planet', 460.0, 0, false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Main-sequence G-type star', 460.0, 0, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in Earth’s night sky', 242.0, 9, false, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'Closest known star to the Sun', 450.0, 4, false, 1);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 'Bright binary star system', 60.0, 97, false, 2);
INSERT INTO public.star VALUES (5, 'Beta Trianguli', 'Binary star in Triangulum galaxy', 300.0, 127, false, 3);
INSERT INTO public.star VALUES (6, 'R136a1', 'Extremely massive blue star', 2.0, 163000, false, 6);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: blackhole blackhole_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_unique UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon name_moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT name_moon_name_unique UNIQUE (name);


--
-- Name: star name_star_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT name_star_unique UNIQUE (name);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: blackhole blackhole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

