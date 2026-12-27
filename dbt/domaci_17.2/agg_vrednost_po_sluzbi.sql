{% set zone = [1, 2, 3] %}

SELECT
    ks.naziv,
    COUNT(*) AS broj_dostava,
    ROUND(SUM(d.order_value), 2) AS ukupan_iznos_naplacen_za_dostave
    {% for zona in zone %}
    ,SUM(CASE WHEN d.dropoff_zona_key = {{ zona }} THEN 1 ELSE 0 END) AS broj_dostava_zone_{{ zona }}
    {% endfor %}
FROM {{ ref('fact_dostave') }} AS d
LEFT JOIN {{ ref('dim_kurirska_sluzba') }} AS ks
    ON d.sluzba_key = ks.sluzba_key
GROUP BY ks.naziv