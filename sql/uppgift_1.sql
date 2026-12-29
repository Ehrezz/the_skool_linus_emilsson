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