select
    pokemon_type,
    count(distinct pokemon_id) filter (where type_slot = 1) as primary_count,
    count(distinct pokemon_id) as all_slots_count
from {{ ref('pokemon_types') }}
group by pokemon_type


--primary_count = How many Pokemon have x as their first type?
--all_slots_count = How many Pokemon have x anywhere in their types?

-- BUILD: dbt build --profiles-dir . --select +pokemon_by_type +pokemon_type_comparison
-- SHOW: dbt show --profiles-dir . --select pokemon_type_comparison --limit 20
