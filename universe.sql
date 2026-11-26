--
-- PostgreSQL database dump
--

\restrict PS03nGdCG7P4XlJqQa2iTZ5aqHfFWebsSqEZATycbhU8Bmr8Pmpga0QKVXK7CWY

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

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
-- Name: universe; Type: DATABASE; Schema: -; Owner: dell500
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.UTF-8';


ALTER DATABASE universe OWNER TO dell500;

\unrestrict PS03nGdCG7P4XlJqQa2iTZ5aqHfFWebsSqEZATycbhU8Bmr8Pmpga0QKVXK7CWY
\connect universe
\restrict PS03nGdCG7P4XlJqQa2iTZ5aqHfFWebsSqEZATycbhU8Bmr8Pmpga0QKVXK7CWY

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
-- Name: constellation; Type: TABLE; Schema: public; Owner: dell500
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    brightest_star character varying(60) NOT NULL,
    area_sq_deg integer NOT NULL,
    visible_northern_hemisphere boolean NOT NULL
);


ALTER TABLE public.constellation OWNER TO dell500;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: dell500
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.constellation_constellation_id_seq OWNER TO dell500;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: dell500
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: dell500
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_type character varying(40) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth_kly integer,
    has_active_core boolean NOT NULL,
    description text
);


ALTER TABLE public.galaxy OWNER TO dell500;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: dell500
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO dell500;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: dell500
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: dell500
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric(6,2),
    is_spherical boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    description text
);


ALTER TABLE public.moon OWNER TO dell500;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: dell500
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO dell500;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: dell500
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: dell500
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(40) NOT NULL,
    orbital_period_days integer NOT NULL,
    gravity_ms2 numeric(5,2),
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.planet OWNER TO dell500;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: dell500
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO dell500;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: dell500
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: dell500
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    mass_solar numeric(8,2),
    is_spherical boolean NOT NULL
);


ALTER TABLE public.star OWNER TO dell500;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: dell500
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.star_star_id_seq OWNER TO dell500;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: dell500
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: dell500
--

INSERT INTO public.constellation VALUES (1, 'Orion', 1, 'Rigel', 594, true);
INSERT INTO public.constellation VALUES (2, 'Lyra', 1, 'Vega', 286, true);
INSERT INTO public.constellation VALUES (3, 'Andromeda Constellation', 2, 'Alpheratz', 722, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: dell500
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 13600, 0, false, 'Our home galaxy containing the Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537, false, 'Nearest major spiral galaxy to the Milky Way.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 2730, false, 'Third-largest member of the Local Group.');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 13250, 29350, true, 'Known for its bright nucleus and large central bulge.');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 400, 23160, true, 'Classic grand-design spiral galaxy.');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 13240, 53490, true, 'Supergiant elliptical galaxy with a massive black hole.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: dell500
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, 27.32, true, false, 'Earth''s only natural satellite.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 0.32, false, false, 'Innermost and larger moon of Mars.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 1.26, false, false, 'Smaller and outer moon of Mars.');
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 1.77, true, true, 'Most volcanically active body in the Solar System.');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 3.55, true, true, 'Ice-covered moon with a subsurface ocean.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 7.15, true, true, 'Largest moon in the Solar System.');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 16.69, true, true, 'Heavily cratered Galilean moon.');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167, 0.50, false, false, 'Third moon of Jupiter in order of distance.');
INSERT INTO public.moon VALUES (9, 'Titan', 6, 5150, 15.95, true, true, 'Largest moon of Saturn with a dense atmosphere.');
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 504, 1.37, true, true, 'Reflective icy moon with water plumes.');
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 396, 0.94, true, false, 'Known for the giant Herschel crater.');
INSERT INTO public.moon VALUES (12, 'Tethys', 6, 1062, 1.89, true, false, 'Mid-sized icy moon of Saturn.');
INSERT INTO public.moon VALUES (13, 'Dione', 6, 1123, 2.74, true, false, 'Composed mainly of water ice.');
INSERT INTO public.moon VALUES (14, 'Rhea', 6, 1527, 4.52, true, false, 'Second-largest moon of Saturn.');
INSERT INTO public.moon VALUES (15, 'Iapetus', 6, 1469, 79.32, true, false, 'Notable for its two-tone coloration.');
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 471, 1.41, true, false, 'Smallest and innermost of Uranus''s round moons.');
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 1158, 2.52, true, false, 'Brightest moon of Uranus.');
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, 1169, 4.14, true, false, 'Darkest of the major moons of Uranus.');
INSERT INTO public.moon VALUES (19, 'Titania', 7, 1577, 8.71, true, false, 'Largest moon of Uranus.');
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2707, 5.88, true, true, 'Largest moon of Neptune with a retrograde orbit.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: dell500
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 88, 3.70, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 225, 8.87, false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 365, 9.81, true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 687, 3.71, false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 4333, 24.79, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 10759, 10.44, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 30687, 8.69, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 60190, 11.15, false, true);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', 11, 10.50, false, true);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Super-Earth', 1928, 14.20, false, true);
INSERT INTO public.planet VALUES (11, 'Sirius b1', 3, 'Gas Giant', 400, 18.00, false, true);
INSERT INTO public.planet VALUES (12, 'Vega Prime', 4, 'Terrestrial', 310, 9.10, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: dell500
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 4600, 1.00, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 4850, 0.12, true);
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 'A1V', 242, 2.06, true);
INSERT INTO public.star VALUES (4, 'Vega', 1, 'A0Va', 455, 2.14, true);
INSERT INTO public.star VALUES (5, 'Alpheratz', 2, 'B8IVpMnHg', 60, 3.60, true);
INSERT INTO public.star VALUES (6, 'Mirach', 2, 'M0III', 2000, 3.00, true);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: dell500
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: dell500
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: dell500
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: dell500
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: dell500
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: constellation constellation_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: dell500
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

\unrestrict PS03nGdCG7P4XlJqQa2iTZ5aqHfFWebsSqEZATycbhU8Bmr8Pmpga0QKVXK7CWY

