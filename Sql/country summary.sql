CREATE TABLE country_summary AS
SELECT country,
       AVG(risk_score) AS risk_score,
       AVG(coverage) AS coverage,
       AVG(gdp) AS gdp,
       AVG(amr_total) AS amr_total,
       AVG(immunization_efficiency) AS efficiency
FROM fact_health
GROUP BY country;


select * from country_summary