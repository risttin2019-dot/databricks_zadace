SELECT
    {{ kategorija_trajanja('trajanje_min') }} AS kategorija_trajanja,
    COUNT(*) AS broj_dostava,
    ROUND(SUM(order_value), 2) AS ukupna_vrednost,
    ROUND(AVG(order_value), 2) AS prosecna_vrednost
FROM {{ ref('fact_dostave') }}
WHERE order_value > {{ var("minimalna_vrednost") }}
GROUP BY 1