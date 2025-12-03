SELECT * FROM Observations
LIMIT 10;

SELECT DISTINCT region_id
FROM observations;

SELECT COUNT(DISTINCT species_id) AS total_species FROM observations;

SELECT * FROM observations
WHERE region_id = 2;

SELECT * FROM observations
WHERE observation_date = '1998-08-08';

SELECT region_id, COUNT (*) AS total_observations
FROM observations
GROUP BY region_id
ORDER BY total_observations DESC;

SELECT species_id, COUNT (*) AS total_species
FROM observations
GROUP BY species_id
ORDER BY total_species DESC
LIMIT 5;

SELECT species_id, COUNT(*) AS observation_count
FROM observations
GROUP BY species_id
HAVING observation_count < 5
ORDER BY observation_count ASC;

SELECT observer, COUNT (*) AS total
FROM observations
GROUP BY observer
ORDER BY total DESC;

SELECT observation.id, regions.name AS region_name, observations.observation_date
FROM observations
JOIN region ON observations.region_id = regions.id;

SELECT observation.id, species.scientific_name
FROM observations
JOIN species ON observations.species_id = species.id;

SELECT regions.name AS region, species.scientific_name, COUNT (*)AS total
FROM observations
JOIN species ON observations.species_id =species.id
JOIN regions ON observations.species_id =region.id
GROUP BY region, species.scientific_name
GROUP BY region, total DESC;
