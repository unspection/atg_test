# Pokémon primary types

This project fetches Pokémon IDs 1–20 from PokéAPI and stores the raw JSON
in a local DuckDB database. dbt extracts each Pokémon’s ID, name, and
primary type, then counts Pokémon by primary type.

## Findings

Bug was the most common primary type in this sample, with 6 of 20
Pokémon. Normal followed with 5. Fire, Grass, and Water each had 3.
The sample covers IDs 1–20 and counts only each Pokémon’s primary type.

## Run locally
Run the full pipeline with one command:

```bash
bash run_pipeline.sh
```

The script loads data from PokéAPI, builds `pokemon_details` before
`pokemon_by_type`, and prints the counts by primary type. It stops if
any step fails.