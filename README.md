# The Skool - SQL projekt

## Introduktion

Projektet analyserar statistik från Myndigheten för yrkeshögskolan från 2025 med SQL och DuckDB.

Syftet är att underlätta för framtida utbildningssatsningar genom att analysera beviljade och avslagna utbildningsansökningar.

## Verktyg

- SQL
- DuckDB
- Visual Studio Code
- Git & GitHub

## Datakälla

Data hämtas från myh.2025.xlsx som består av 1184 rader och 28 kolumner.


## Uppgift 1 - Explorativ dataanalys

I denna uppgift analyserades utbildningsansökningar
utifrån utbildningsområden, utbildningsanordnare,
geografisk fördelning och studieform.

### Viktiga resultat

- Ekonomi, administration och försäljning hade flest
  ansökningar med totalt 239.
- Teknik och tillverkning hade flest beviljade
  ansökningar med totalt 117.
- Data/IT hade 220 ansökningar, varav 31 beviljades
  och 189 avslogs.
- Data/IT hade en beviljandegrad på cirka 14,1 %.


### Antal ansökningar per utbildningsområde

![Antal ansökningar](images/1a_ansokningar.png)

Resultatet visar att ekonomi, administration och
försäljning hade flest ansökningar under 2025.

### Beviljade ansökningar

![Beviljade ansökningar](images/1b_beviljade.png)

Resultatet visar att teknik och tillverkning hade
flest beviljade ansökningar med totalt 117.

### Fördelning av studieform

![Studieform](images/1h_studieform.png)

Analysen visar den procentuella fördelningen mellan
distansutbildningar och bundna utbildningar inom
respektive utbildningsområde.

## Uppgift 2 - Datadrivna beslut

I denna uppgift användes mer avancerade SQL-funktioner
för att besvara tre egna frågeställningar som kan hjälpa
The Skool med framtida utbildningssatsningar.

### Window functions

Med RANK() identifierades vilka utbildningsanordnare
som hade flest beviljade ansökningar inom respektive
utbildningsområde.

Nackademin hade flest beviljade ansökningar inom
Data/IT med totalt 7.

![Window function](images/2a_ranking.png)

### Set operations

Med INTERSECT identifierades 14 olika utbildningsnamn
inom Data/IT som förekom bland både beviljade och
avslagna ansökningar.

![Set operation](images/2b_intersect.png)

### Regex functions

Med regexp_matches() identifierades 44 ansökningar
inom Data/IT där utbildningsnamnet innehöll AI,
Cloud eller DevOps som separata ord.

Det motsvarar 20 % av samtliga ansökningar inom Data/IT.

## Körinstruktioner

1. Klona projektets GitHub-repository.
2. Installera DuckDB.
3. Starta DuckDB från projektmappen.
4. Installera Excel-tillägget med `INSTALL excel;`.
5. Kör `sql/uppgift_0.sql` för att importera datamängden.
6. Kör `sql/uppgift_1.sql` för den explorativa dataanalysen.
7. Kör `sql/uppgift_2.sql` för de egna frågeställningarna.

SQL-filerna kan köras i DuckDB med kommandot `.read`,
exempelvis `.read sql/uppgift_0.sql`.

## AI-användning

AI har använts som stöd till att förstå SQL under projektets gång. 

Det har även använts för att felsöka vid problem som förekommer.

Till sist har det använts för att hjälpa mig strukturera uppgiften.
