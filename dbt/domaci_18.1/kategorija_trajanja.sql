{% macro kategorija_trajanja(kolona) %}
    case
        when {{ kolona }} is null then null
        when {{ kolona }} <= 30 then 'Kratka'
        when {{ kolona }} <= 60 then 'Srednja'
        else 'Duga'
    end
{% endmacro %}