# Pokémon type analysis

This project fetches Pokémon IDs 1–20 from PokéAPI and stores the raw JSON in a local DuckDB database. This project fetches Pokémon IDs 1–20 from PokéAPI and stores the raw JSON in a local DuckDB database. dbt builds four views that show how type counts change when secondary types are included.

## Findings

Bug was the most common primary type, with 6 of 20 Pokémon. Normal followed with 5, and Fire, Grass, and Water each had 3.

When both type slots were counted, Poison tied with Bug at 6 Pokémon, and Flying tied with Normal at 5. Poison and Flying appeared only as secondary types in this sample.

Each Pokémon counts once per type it has, so the all-slots counts add up to more than 20.

## dbt transformations

```text
raw_pokemon (loaded by ingest.py)
├── pokemon_details
│   └── pokemon_by_type
└── pokemon_types
    └── pokemon_type_comparison
```

- `pokemon_details` extracts the ID, name, and primary type for each Pokémon. `pokemon_by_type` uses it to count Pokémon by primary type.
- `pokemon_types` expands the JSON types array into one row per Pokémon per type. `pokemon_type_comparison` uses it to compare primary-only counts with counts across both type slots.

Three data tests check that Pokémon IDs are present and unique and that every Pokémon has a primary type.

## Run with Docker

With Docker running, build the image from the repository root:

```bash
docker build -t pokemon-pipeline ./pokemon
```

Start a container from the image:

```bash
docker run --rm pokemon-pipeline
```

The container runs `run_pipeline.sh` automatically, creates a fresh DuckDB database, and prints both reports to the terminal. Docker removes the container and its database when the run ends. The image stays available for future runs.

## Run locally with Python

From the repository root, enter the `pokemon` directory and install the dependencies in a Python 3.12 virtual environment:

```bash
cd pokemon
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install "dbt-core==1.11.0" "dbt-duckdb==1.11.1" requests
```

Once setup is complete, run the full pipeline with one command:

```bash
bash run_pipeline.sh
```

The script loads the API data, builds the four dbt views in dependency order, runs the three data tests, and prints both reports. It stops if any step fails.