select
    cast(p.payload ->> 'id' as integer) as pokemon_id,
    p.payload ->> 'name' as pokemon_name,
    t.value ->> '$.type.name' as pokemon_type,
    cast(t.value ->> 'slot' as integer) as type_slot
from raw_pokemon as p
cross join lateral json_each(p.payload, '$.types') as t -- json_each turns each entry in a Pokémon’s types array into its own row

-- BUILD VIEW: dbt run --profiles-dir . --select pokemon_types
-- SHOW VIEW: dbt show --profiles-dir . --inline "select * from main.pokemon_types order by pokemon_name, type_slot" --limit 10
