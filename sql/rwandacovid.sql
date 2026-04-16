-- ============================================================
-- 🇷🇼 COVID-19 RWANDA DATA ANALYSIS PROJECT
-- ============================================================
-- Author: Your Name
-- Description: Full-scale SQL analysis using WHO-style dataset
-- Focus: Rwanda + Africa comparison + Vaccination impact
-- ============================================================

-- ============================
-- DATABASE SETUP
-- ============================

CREATE DATABASE CovidProject;
GO

USE CovidProject;
GO

-- ============================
-- TABLE CREATION (FULL DATASET)
-- ============================

CREATE TABLE CovidData (
iso_code NVARCHAR(10),
continent NVARCHAR(50),
location NVARCHAR(100),
date DATE,


total_cases FLOAT,
new_cases FLOAT,
new_cases_smoothed FLOAT,

total_deaths FLOAT,
new_deaths FLOAT,
new_deaths_smoothed FLOAT,

total_cases_per_million FLOAT,
new_cases_per_million FLOAT,
new_cases_smoothed_per_million FLOAT,

total_deaths_per_million FLOAT,
new_deaths_per_million FLOAT,
new_deaths_smoothed_per_million FLOAT,

reproduction_rate FLOAT,

icu_patients FLOAT,
icu_patients_per_million FLOAT,

hosp_patients FLOAT,
hosp_patients_per_million FLOAT,

weekly_icu_admissions FLOAT,
weekly_icu_admissions_per_million FLOAT,

weekly_hosp_admissions FLOAT,
weekly_hosp_admissions_per_million FLOAT,

new_tests FLOAT,
total_tests FLOAT,
total_tests_per_thousand FLOAT,

new_tests_per_thousand FLOAT,
new_tests_smoothed FLOAT,
new_tests_smoothed_per_thousand FLOAT,

positive_rate FLOAT,
tests_per_case FLOAT,
tests_units NVARCHAR(50),

total_vaccinations FLOAT,
people_vaccinated FLOAT,
people_fully_vaccinated FLOAT,

new_vaccinations FLOAT,
new_vaccinations_smoothed FLOAT,

total_vaccinations_per_hundred FLOAT,
people_vaccinated_per_hundred FLOAT,
people_fully_vaccinated_per_hundred FLOAT,
new_vaccinations_smoothed_per_million FLOAT,

stringency_index FLOAT,

population FLOAT,
population_density FLOAT,
median_age FLOAT,

aged_65_older FLOAT,
aged_70_older FLOAT,

gdp_per_capita FLOAT,
extreme_poverty FLOAT,

cardiovasc_death_rate FLOAT,
diabetes_prevalence FLOAT,

female_smokers FLOAT,
male_smokers FLOAT,

handwashing_facilities FLOAT,
hospital_beds_per_thousand FLOAT,

life_expectancy FLOAT,
human_development_index FLOAT


);
GO

-- ============================
-- DATA IMPORT (CSV)
-- ============================

BULK INSERT CovidData
FROM 'C:\temp\covid_data.csv'
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
ROWTERMINATOR = '\n',
KEEPNULLS,
TABLOCK
);
GO

-- ============================
-- DATA CLEANING
-- ============================

-- Remove aggregated rows like 'World'
SELECT *
FROM CovidData
WHERE continent IS NOT NULL;
GO

-- ============================
-- EXPLORATORY DATA ANALYSIS
-- ============================

-- Preview Rwanda data
SELECT *
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY date;
GO

-- ============================
-- ANALYSIS QUESTIONS
-- ============================

-- ============================================================
-- Q1: Percentage of Population Infected (Rwanda)
-- ============================================================

SELECT
date,
population,
total_cases,
(total_cases / population) * 100 AS infection_rate
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY date;
GO

-- ============================================================
-- Q2: Death Rate Trend (Rwanda)
-- ============================================================

SELECT
date,
total_cases,
total_deaths,
(total_deaths / NULLIF(total_cases,0)) * 100 AS death_rate
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY date;
GO

-- ============================================================
-- Q3: Highest Infection Growth Periods
-- ============================================================

SELECT TOP 5
date,
new_cases
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY new_cases DESC;
GO

-- ============================================================
-- Q4: Rwanda vs Africa Comparison
-- ============================================================

SELECT
location,
MAX((total_cases / population)) * 100 AS infection_rate
FROM CovidData
WHERE continent = 'Africa'
GROUP BY location, population
ORDER BY infection_rate DESC;
GO

-- ============================================================
-- Q5: Vaccination vs Cases Trend
-- ============================================================

SELECT
date,
new_cases,
new_vaccinations
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY date;
GO

-- ============================================================
-- Q6: Peak Cases and Deaths
-- ============================================================

SELECT TOP 5
date,
new_cases,
new_deaths
FROM CovidData
WHERE location = 'Rwanda'
ORDER BY new_cases DESC;
GO

-- ============================================================
-- Q7: Underreporting vs Control (Africa Comparison)
-- ============================================================

SELECT
location,
MAX((total_cases / population)) * 100 AS infection_rate
FROM CovidData
WHERE continent = 'Africa'
GROUP BY location, population
ORDER BY infection_rate ASC;
GO

-- ============================
-- ADVANCED ANALYSIS (BONUS)
-- ============================

-- Rolling vaccination trend

SELECT
date,
SUM(CAST(new_vaccinations AS FLOAT))
OVER (ORDER BY date) AS rolling_vaccinated
FROM CovidData
WHERE location = 'Rwanda';
GO

-- ============================================================
-- END OF PROJECT
-- ============================================================
