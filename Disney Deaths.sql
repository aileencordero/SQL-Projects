SELECT * 
FROM incidents;

-- Which Disney Resort had the most deaths?
SELECT COUNT(state), state
FROM incidents
GROUP BY state 
ORDER BY state desc;

-- 10 most common causes of death?
SELECT death_how, COUNT(*) AS total_deaths
FROM incidents
GROUP BY death_how
ORDER BY total_deaths DESC
LIMIT 10;

-- Deaths by gender
SELECT gender, COUNT(*) AS total_deaths
FROM incidents
GROUP BY gender
ORDER BY total_deaths DESC;

-- Which areas had the most deaths?
SELECT area, COUNT(*) AS total_deaths, death_caused, death_how, loc_time
FROM incidents
GROUP BY area, death_caused, death_how, loc_time
ORDER BY total_deaths DESC
LIMIT 10;

-- Which year had the most incidents?
SELECT EXTRACT(YEAR FROM doi) as year, COUNT(*) AS total_deaths
FROM incidents
GROUP BY year
ORDER BY total_deaths desc
LIMIT 10;
