-- Load Excel extension
LOAD excel;

-- Import data from Excel
CREATE OR REPLACE TABLE utbildningar AS
SELECT *
FROM read_xlsx(
    'data/myh.2025.xlsx',
    sheet = 'Tabell 3',
    range = 'A7:AB1191',
    header = true
);

-- Verify imported data
SELECT COUNT(*)
FROM utbildningar;