-- 1a: Antal ansökningar per utbildningsområde

SELECT Utbildningsområde, COUNT(*) AS antal_ansokningar
FROM utbildningar
GROUP BY Utbildningsområde
ORDER BY antal_ansokningar DESC;


-- 1b: Antal beviljade ansökningar per utbildningsområde

SELECT Utbildningsområde, COUNT(*) AS antal_beviljade
FROM utbildningar
WHERE Beslut = 'Beviljad'
GROUP BY Utbildningsområde
ORDER BY antal_beviljade DESC;


-- 1c: Antal avslagna ansökningar per utbildningsområde

SELECT Utbildningsområde, COUNT(*) AS antal_avslagna
FROM utbildningar
WHERE Beslut = 'Avslag'
GROUP BY Utbildningsområde
ORDER BY antal_avslagna DESC;