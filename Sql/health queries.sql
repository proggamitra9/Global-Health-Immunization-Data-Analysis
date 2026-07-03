--Top Risk Countries

SELECT country,
       AVG(risk_score) AS avg_risk_score
FROM fact_health
GROUP BY country
ORDER BY avg_risk_score DESC
LIMIT 10;

--Average Coverage by Continent

SELECT continent,
       AVG(coverage) AS avg_coverage
FROM fact_health
GROUP BY continent
ORDER BY avg_coverage DESC;

--Vaccine Performance

SELECT vaccine,
       AVG(coverage) AS avg_coverage
FROM fact_health
GROUP BY vaccine
ORDER BY avg_coverage DESC;



--High Risk Low GDP Countries

SELECT country,
       AVG(risk_score) AS avg_risk_score,
       AVG(gdp) AS avg_gdp
FROM fact_health
GROUP BY country
HAVING AVG(risk_score) > 70
ORDER BY avg_gdp ASC;

--Immunization Efficiency Leader

SELECT country,
       AVG(immunization_efficiency) AS avg_efficiency
FROM fact_health
GROUP BY country
ORDER BY avg_efficiency DESC
LIMIT 10;

--Gender Mortality Gap

SELECT country,
       AVG(amr_gap) AS avg_amr_gap
FROM fact_health
GROUP BY country
ORDER BY avg_amr_gap DESC
LIMIT 10;

--Year-over-Year Mortality Change

SELECT 
    country,
    vaccine,
    ROUND(AVG(CASE WHEN year = 2020 THEN amr_total END)::NUMERIC, 2) AS mortality_2020,
    ROUND(AVG(CASE WHEN year = 2021 THEN amr_total END)::NUMERIC, 2) AS mortality_2021,
    ROUND(
        ((AVG(CASE WHEN year = 2021 THEN amr_total END) - 
          AVG(CASE WHEN year = 2020 THEN amr_total END)) / 
         NULLIF(AVG(CASE WHEN year = 2020 THEN amr_total END), 0))::NUMERIC * 100, 2
    ) AS mortality_change_pct
FROM fact_health
WHERE year IN (2020, 2021)
GROUP BY country, vaccine
HAVING COUNT(CASE WHEN year = 2020 THEN 1 END) > 0 
   AND COUNT(CASE WHEN year = 2021 THEN 1 END) > 0  
ORDER BY mortality_change_pct DESC
LIMIT 15;

--5-Year Coverage Growth Leaders
-- First check your years
SELECT DISTINCT year FROM fact_health ORDER BY year;

-- Using this if have 2015 and 2021
SELECT 
    country,
    vaccine,
    ROUND(MAX(CASE WHEN year = 2015 THEN coverage END)::NUMERIC, 2) AS coverage_2015,
    ROUND(MAX(CASE WHEN year = 2021 THEN coverage END)::NUMERIC, 2) AS coverage_2021,
    ROUND((MAX(CASE WHEN year = 2021 THEN coverage END) - 
           MAX(CASE WHEN year = 2015 THEN coverage END))::NUMERIC, 2) AS growth_5yr
FROM fact_health
WHERE year IN (2015, 2021)
GROUP BY country, vaccine
HAVING MAX(CASE WHEN year = 2015 THEN coverage END) IS NOT NULL
   AND MAX(CASE WHEN year = 2021 THEN coverage END) IS NOT NULL
ORDER BY growth_5yr DESC
LIMIT 15;

--Consistency Score

SELECT 
    country,
    vaccine,
    ROUND(AVG(coverage)::NUMERIC, 2) AS avg_coverage,
    ROUND(STDDEV(coverage)::NUMERIC, 2) AS consistency_score,
    COUNT(coverage) AS years_tracked
FROM fact_health
WHERE year >= 2015
  AND coverage IS NOT NULL
GROUP BY country, vaccine
HAVING AVG(coverage) >= 90 
   AND STDDEV(coverage) < 5
   AND COUNT(coverage) >= 5  
ORDER BY consistency_score ASC
LIMIT 10;

--Risk Score Decomposition

WITH ranked_risk AS (
    SELECT 
        country,
        risk_score,
        ROUND(((100 - coverage) * 0.4)::NUMERIC, 2) AS coverage_risk,
        ROUND((amr_total_norm * 40)::NUMERIC, 2) AS mortality_risk,
        ROUND(((100 - (gdp / (SELECT MAX(gdp) FROM fact_health)) * 100) * 0.2)::NUMERIC, 2) AS gdp_risk,
        ROW_NUMBER() OVER (PARTITION BY country ORDER BY risk_score DESC) AS rn
    FROM fact_health
    WHERE year = 2021
)
SELECT 
    country,
    risk_score,
    coverage_risk,
    mortality_risk,
    gdp_risk
FROM ranked_risk
WHERE rn = 1
ORDER BY risk_score DESC
LIMIT 10;

--Intervention Priority

WITH ranked_priority AS (
    SELECT 
        country,
        vaccine,
        ROUND(AVG(risk_score)::NUMERIC, 2) AS avg_risk,
        ROUND(AVG(coverage_gap)::NUMERIC, 2) AS avg_coverage_gap,
        ROUND(AVG(amr_total)::NUMERIC, 2) AS avg_mortality,
        ROUND((AVG(risk_score) * 0.4 + AVG(coverage_gap) * 0.3 + AVG(amr_total_norm) * 30)::NUMERIC, 2) AS intervention_priority,
        ROW_NUMBER() OVER (PARTITION BY country ORDER BY (AVG(risk_score) * 0.4 + AVG(coverage_gap) * 0.3 + AVG(amr_total_norm) * 30) DESC) AS rn
    FROM fact_health
    WHERE year = 2021 AND risk_category = 'High Risk'
    GROUP BY country, vaccine
)
SELECT 
    country,
    vaccine,
    avg_risk,
    avg_coverage_gap,
    avg_mortality,
    intervention_priority
FROM ranked_priority
WHERE rn = 1
ORDER BY intervention_priority DESC
LIMIT 15;

--GDP vs Mortality Quintile

WITH ranked AS (
    SELECT 
        country,
        AVG(gdp) AS avg_gdp,
        AVG(amr_total) AS avg_mortality,
        NTILE(5) OVER (ORDER BY AVG(gdp)) AS gdp_quintile
    FROM fact_health
    GROUP BY country
)
SELECT 
    gdp_quintile,
    CASE gdp_quintile
        WHEN 1 THEN 'Lowest GDP (Q1)'
        WHEN 2 THEN 'Low GDP (Q2)'
        WHEN 3 THEN 'Middle GDP (Q3)'
        WHEN 4 THEN 'High GDP (Q4)'
        WHEN 5 THEN 'Highest GDP (Q5)'
    END AS gdp_category,
    ROUND(MIN(avg_gdp)::NUMERIC, 2) AS min_gdp,
    ROUND(MAX(avg_gdp)::NUMERIC, 2) AS max_gdp,
    ROUND(AVG(avg_mortality)::NUMERIC, 2) AS avg_mortality,
    COUNT(*) AS countries
FROM ranked
GROUP BY gdp_quintile
ORDER BY gdp_quintile;

--Development Level × Vaccine Performance

SELECT 
    development_level,
    vaccine,
    ROUND(AVG(coverage)::NUMERIC, 2) AS avg_coverage,
    ROUND(AVG(amr_total)::NUMERIC, 2) AS avg_mortality,
    ROUND(AVG(immunization_efficiency)::NUMERIC, 4) AS avg_efficiency,
    COUNT(DISTINCT country) AS countries
FROM fact_health
WHERE year = 2021
GROUP BY development_level, vaccine
ORDER BY 
    CASE development_level
        WHEN 'High' THEN 1
        WHEN 'Average' THEN 2
        WHEN 'Unknown' THEN 3
        WHEN 'Short' THEN 4
    END,
    vaccine;