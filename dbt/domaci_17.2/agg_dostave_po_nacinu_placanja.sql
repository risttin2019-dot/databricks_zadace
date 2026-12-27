{{ config(materialized='view') }}

SELECT
    payment_type,
    COUNT(*) AS broj_dostava,
    ROUND(SUM(order_value), 2) AS ukupna_vrednost,
    ROUND(AVG(order_value), 2) AS prosecna_vrednost_dostave,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS procenat_u_ukupnom_broju
FROM {{ ref("fact_dostave") }}
GROUP BY 1
