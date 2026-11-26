DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\c universe

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    galaxy_type VARCHAR(40) NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth_kly INT,
    has_active_core BOOLEAN NOT NULL,
    description TEXT
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    spectral_type VARCHAR(20) NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    mass_solar NUMERIC(8, 2),
    is_spherical BOOLEAN NOT NULL
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    planet_type VARCHAR(40) NOT NULL,
    orbital_period_days INT NOT NULL,
    gravity_ms2 NUMERIC(5, 2),
    has_life BOOLEAN NOT NULL,
    is_spherical BOOLEAN NOT NULL
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    diameter_km INT NOT NULL,
    orbital_period_days NUMERIC(6, 2),
    is_spherical BOOLEAN NOT NULL,
    has_atmosphere BOOLEAN NOT NULL,
    description TEXT
);

CREATE TABLE constellation (
    constellation_id SERIAL PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    brightest_star VARCHAR(60) NOT NULL,
    area_sq_deg INT NOT NULL,
    visible_northern_hemisphere BOOLEAN NOT NULL
);

-- 6 Galaxies
INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, distance_from_earth_kly, has_active_core, description) VALUES
('Milky Way', 'Barred Spiral', 13600, 0, FALSE, 'Our home galaxy containing the Solar System.'),
('Andromeda', 'Spiral', 10000, 2537, FALSE, 'Nearest major spiral galaxy to the Milky Way.'),
('Triangulum', 'Spiral', 12000, 2730, FALSE, 'Third-largest member of the Local Group.'),
('Sombrero', 'Lenticular', 13250, 29350, TRUE, 'Known for its bright nucleus and large central bulge.'),
('Whirlpool', 'Spiral', 400, 23160, TRUE, 'Classic grand-design spiral galaxy.'),
('Messier 87', 'Elliptical', 13240, 53490, TRUE, 'Supergiant elliptical galaxy with a massive black hole.');

-- 6 Stars
INSERT INTO star (name, galaxy_id, spectral_type, age_in_millions_of_years, mass_solar, is_spherical) VALUES
('Sun', 1, 'G2V', 4600, 1.00, TRUE),
('Proxima Centauri', 1, 'M5.5Ve', 4850, 0.12, TRUE),
('Sirius A', 1, 'A1V', 242, 2.06, TRUE),
('Vega', 1, 'A0Va', 455, 2.14, TRUE),
('Alpheratz', 2, 'B8IVpMnHg', 60, 3.60, TRUE),
('Mirach', 2, 'M0III', 2000, 3.00, TRUE);

-- 12 Planets
INSERT INTO planet (name, star_id, planet_type, orbital_period_days, gravity_ms2, has_life, is_spherical) VALUES
('Mercury', 1, 'Terrestrial', 88, 3.70, FALSE, TRUE),
('Venus', 1, 'Terrestrial', 225, 8.87, FALSE, TRUE),
('Earth', 1, 'Terrestrial', 365, 9.81, TRUE, TRUE),
('Mars', 1, 'Terrestrial', 687, 3.71, FALSE, TRUE),
('Jupiter', 1, 'Gas Giant', 4333, 24.79, FALSE, TRUE),
('Saturn', 1, 'Gas Giant', 10759, 10.44, FALSE, TRUE),
('Uranus', 1, 'Ice Giant', 30687, 8.69, FALSE, TRUE),
('Neptune', 1, 'Ice Giant', 60190, 11.15, FALSE, TRUE),
('Proxima b', 2, 'Terrestrial', 11, 10.50, FALSE, TRUE),
('Proxima c', 2, 'Super-Earth', 1928, 14.20, FALSE, TRUE),
('Sirius b1', 3, 'Gas Giant', 400, 18.00, FALSE, TRUE),
('Vega Prime', 4, 'Terrestrial', 310, 9.10, FALSE, TRUE);

-- 20 Moons
INSERT INTO moon (name, planet_id, diameter_km, orbital_period_days, is_spherical, has_atmosphere, description) VALUES
('Moon', 3, 3474, 27.32, TRUE, FALSE, 'Earth''s only natural satellite.'),
('Phobos', 4, 22, 0.32, FALSE, FALSE, 'Innermost and larger moon of Mars.'),
('Deimos', 4, 12, 1.26, FALSE, FALSE, 'Smaller and outer moon of Mars.'),
('Io', 5, 3643, 1.77, TRUE, TRUE, 'Most volcanically active body in the Solar System.'),
('Europa', 5, 3122, 3.55, TRUE, TRUE, 'Ice-covered moon with a subsurface ocean.'),
('Ganymede', 5, 5268, 7.15, TRUE, TRUE, 'Largest moon in the Solar System.'),
('Callisto', 5, 4821, 16.69, TRUE, TRUE, 'Heavily cratered Galilean moon.'),
('Amalthea', 5, 167, 0.50, FALSE, FALSE, 'Third moon of Jupiter in order of distance.'),
('Titan', 6, 5150, 15.95, TRUE, TRUE, 'Largest moon of Saturn with a dense atmosphere.'),
('Enceladus', 6, 504, 1.37, TRUE, TRUE, 'Reflective icy moon with water plumes.'),
('Mimas', 6, 396, 0.94, TRUE, FALSE, 'Known for the giant Herschel crater.'),
('Tethys', 6, 1062, 1.89, TRUE, FALSE, 'Mid-sized icy moon of Saturn.'),
('Dione', 6, 1123, 2.74, TRUE, FALSE, 'Composed mainly of water ice.'),
('Rhea', 6, 1527, 4.52, TRUE, FALSE, 'Second-largest moon of Saturn.'),
('Iapetus', 6, 1469, 79.32, TRUE, FALSE, 'Notable for its two-tone coloration.'),
('Miranda', 7, 471, 1.41, TRUE, FALSE, 'Smallest and innermost of Uranus''s round moons.'),
('Ariel', 7, 1158, 2.52, TRUE, FALSE, 'Brightest moon of Uranus.'),
('Umbriel', 7, 1169, 4.14, TRUE, FALSE, 'Darkest of the major moons of Uranus.'),
('Titania', 7, 1577, 8.71, TRUE, FALSE, 'Largest moon of Uranus.'),
('Triton', 8, 2707, 5.88, TRUE, TRUE, 'Largest moon of Neptune with a retrograde orbit.');

-- 3 Constellations
INSERT INTO constellation (name, galaxy_id, brightest_star, area_sq_deg, visible_northern_hemisphere) VALUES
('Orion', 1, 'Rigel', 594, TRUE),
('Lyra', 1, 'Vega', 286, TRUE),
('Andromeda Constellation', 2, 'Alpheratz', 722, TRUE);

