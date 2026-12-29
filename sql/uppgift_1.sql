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

-- 1d: Beviljade ansökningar per utbildningsnamn inom Data/IT

SELECT Utbildningsnamn, COUNT(*) AS antal_beviljade
FROM utbildningar
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY antal_beviljade DESC;

-- 1e: Avslagna ansökningar per utbildningsnamn inom Data/IT

SELECT Utbildningsnamn, COUNT(*) AS antal_avslagna
FROM utbildningar
WHERE Beslut = 'Avslag' AND Utbildningsområde = 'Data/IT'
GROUP BY Utbildningsnamn
ORDER BY antal_avslagna DESC;

-- 1f: Beviljade ansökningar per utbildningsanordnare och utbildningsnamn inom Data/IT

SELECT "Utbildningsanordnare administrativ enhet", Utbildningsnamn, COUNT(*) AS antal_beviljade
FROM utbildningar
WHERE Beslut = 'Beviljad' AND Utbildningsområde = 'Data/IT'
GROUP BY "Utbildningsanordnare administrativ enhet", Utbildningsnamn
ORDER BY antal_beviljade DESC;

-- 1g: Topp 5 län med flest beviljade ansökningar

SELECT Län, COUNT(*) AS antal_beviljade
FROM utbildningar
WHERE Beslut = 'Beviljad' AND Län <> 'Flera kommuner'
GROUP BY Län
ORDER BY antal_beviljade DESC
LIMIT 5;

-- 1h: Andelar distans och bundna utbildningar per utbildningsområde

SELECT Utbildningsområde, 
COUNT (*) AS totalt,
ROUND(100.0 * SUM(CASE WHEN Studieform = 'Distans' THEN 1 ELSE 0 END) / COUNT(*), 2) AS andel_distans,
ROUND(100.0 * SUM(CASE WHEN Studieform = 'Bunden' THEN 1 ELSE 0 END) / COUNT(*), 2) AS andel_bundna
FROM utbildningar
GROUP BY Utbildningsområde;

-- 1i: Antal utbildningar som innehåller ordet AI

SELECT COUNT(*) AS antal_ai_utbildningar
FROM utbildningar
WHERE regexp_matches(Utbildningsnamn, '\bAI\b', 'i');