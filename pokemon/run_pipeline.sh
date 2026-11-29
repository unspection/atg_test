#!/usr/bin/env bash
set -e # stop script if failure

cd "$(dirname "$0")"

python ingest.py

#pokemon_types must build before pokemon_type_comparison
#pokemon_details must build before pokemon_by_type
dbt build --profiles-dir . --select +pokemon_by_type +pokemon_type_comparison

dbt show --profiles-dir . --inline \
  "select * from main.pokemon_by_type order by pokemon_count desc, primary_type"

dbt show --profiles-dir . --limit 20 --inline \
  "select * from main.pokemon_type_comparison order by all_slots_count desc, pokemon_type"


# bash run_pipeline.sh