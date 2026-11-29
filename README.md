# Pokémon primary types

This project fetches Pokémon IDs 1–20 from PokéAPI and stores the raw JSON
in a local DuckDB database. dbt extracts each Pokémon’s ID, name, and
primary type, then counts Pokémon by primary type.

## Findings

Bug was the most common primary type in this sample, with 6 of 20 Pokémon. Normal followed with 5. 
Fire, Grass, and Water each had 3. The sample covers IDs 1–20 and counts only each Pokémon’s primary type.

## Run with Docker

With Docker running, build the image from the repository root:

```bash
docker build -t pokemon-pipeline ./pokemon
```

Start a container from that image:

```bash
docker run --rm pokemon-pipeline
```
The container runs run_pipeline.sh automatically, creates a fresh DuckDB database inside the container, 
and prints the counts to the terminal. Docker removes the container and its database when the run ends. 
The image stays available for future runs.

## Run locally with Python

From the repository root, enter the `pokemon` directory and install the
dependencies in a Python 3.12 virtual environment:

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

The script loads data from PokéAPI, builds `pokemon_details` before
`pokemon_by_type`, and prints the counts by primary type. It stops if
any step fails.