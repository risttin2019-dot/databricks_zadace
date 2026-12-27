{{
    config(
        materialized='incremental',
        unique_key=['datum_key', 'payment_type'],
        incremental_strategy='merge'
    )
}}

SELECT
    datum_key,
    payment_type,
    COUNT(*) AS broj_dostava,
    ROUND(SUM(order_value), 2) AS ukupna_vrednost,
    ROUND(AVG(order_value), 2) AS prosecna_vrednost
FROM {{ ref('fact_dostave') }}
{% if is_incremental() %}
WHERE datum_key >= (
    SELECT MAX(datum_key) - INTERVAL 2 DAYS
    FROM {{ this }}
    )
{% endif %}
GROUP BY 1, 2