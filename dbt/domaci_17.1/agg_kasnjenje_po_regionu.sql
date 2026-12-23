{{ config(materialized='view') }}

SELECT
    z.region,
    COUNT(*) AS broj_dostava,
    ROUND(100.0 * AVG(d.kasni), 1) AS procenat_kasnih,
    SUM(CASE WHEN d.payment_type = '1' THEN 1 ELSE 0 END) AS placanje_1,
    SUM(CASE WHEN d.payment_type = '2' THEN 1 ELSE 0 END) AS placanje_2,
    SUM(CASE WHEN d.payment_type = '3' THEN 1 ELSE 0 END) AS placanje_3,
    SUM(CASE WHEN d.trajanje_min > 60 THEN 1 ELSE 0 END) AS duze_od_60_min,
    ROUND(AVG(d.trajanje_min) / 60, 1) AS prosek_trajanja_h
FROM {{ ref('fact_dostave') }} d
LEFT JOIN {{ ref('dim_zona') }} z ON d.pickup_zona_key = z.zona_key
GROUP BY z.region