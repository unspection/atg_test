-- counts the number of each type in pokemon_details model
-- ref('pokemon_details') tells dbt that this model uses the view build in pokemon_details.sql

select
    primary_type,
    count(*) as pokemon_count
from {{ ref('pokemon_details') }}
group by primary_type

-- SHOW VIEW: dbt show --profiles-dir . --select pokemon_by_type --limit 20
-- BUILD VIEW: dbt run --profiles-dir . --select pokemon_by_type