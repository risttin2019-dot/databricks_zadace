{{ config(materialized='incremental', unique_key=['datum_key', 'sluzba_key']) }}

SELECT
    datum_key,
    sluzba_key,
    COUNT(delivery_id) AS broj_dostava,
    SUM(kasni) AS broj_kasnih,
    SUM(order_value) AS ukupna_vrednost,
    ROUND(AVG(trajanje_min) / 60, 1) AS prosek_trajanja_h
FROM {{ ref('fact_dostave') }}
{% if is_incremental() %}
WHERE datum_key >= (SELECT max(datum_key) FROM {{ this }})
{% endif %}
GROUP BY datum_key, sluzba_key