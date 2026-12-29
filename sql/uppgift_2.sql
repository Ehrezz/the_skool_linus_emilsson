-- Uppgift 2a - Window
-- Vilka utbildningsanordnare har flest beviljade
-- ansökningar inom varje utbildningsområde?

-- Detta bidrar till en bättre förståelse av vilka utbildningsanordnare
-- som är mest framgångsrika inom olika områden, vilket kan vara värdefullt för både studenter och utbildningsinstitutioner
-- Det identifierar konkurrenter
-- Underlättar för planering av utbildningsutbud.

SELECT Utbildningsområde,
"Utbildningsanordnare administrativ enhet",
COUNT(*) AS antal_beviljade,
RANK() OVER (
    PARTITION BY Utbildningsområde
    ORDER BY COUNT(*) DESC
) AS placering
FROM utbildningar
WHERE Beslut = 'Beviljad'
GROUP BY Utbildningsområde, "Utbildningsanordnare administrativ enhet"
QUALIFY placering = 1
ORDER BY Utbildningsområde, placering;

-- 2b - Set operation
-- Hjälper The Skool att identifiera utbildningar
-- där ansökningar har olika beslut och undersöker vad
-- som skiljer beviljade från avslagna ansökningar inom samma utbildning.

SELECT Utbildningsnamn
FROM utbildningar
WHERE Beslut = 'Beviljad'
AND Utbildningsområde = 'Data/IT'

INTERSECT

SELECT Utbildningsnamn
FROM utbildningar
WHERE Beslut = 'Avslag'
AND Utbildningsområde = 'Data/IT'
ORDER BY Utbildningsnamn;

-- 2c - Regex function
-- Hur många ansökningar inom Data/IT innehåller
-- AI, Cloud eller DevOps i utbildningsnamnet?

-- Hjälper The Skool att förstå hur vanligt
-- förekommande dessa områden är bland ansökningar
-- vilket ger underlag för utbildningssatsningar i framtiden.
SELECT COUNT(*) AS antal_ansökningar
FROM utbildningar
WHERE Utbildningsområde = 'Data/IT'
AND regexp_matches(Utbildningsnamn, '\b(AI|Cloud|DevOps)\b', 'i');