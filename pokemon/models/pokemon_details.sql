-- turns each raw JSON response into a row with id, name, primary type

-- dbt run --profiles-dir . --select pokemon_details
-- profiles-dir . tells dbt to look in profiles.yml.
-- That’s how it knows to connect to pokemon.duckdb using the dev target.



select
    cast(payload ->> 'id' as integer) as pokemon_id,
    payload ->> 'name' as pokemon_name,
    payload ->> '$.types[0].type.name' as primary_type
from raw_pokemon

-- BUILD VIEW: select pokemon_details tells dbt to build only your model.
-- SHOW VIEW: dbt show --profiles-dir . --inline "select * from main.pokemon_details order by pokemon_id" --limit 5