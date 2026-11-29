import json

import duckdb
import requests

rows = []
for pokemon_id in range(1, 21):
    response = requests.get(
        f"https://pokeapi.co/api/v2/pokemon/{pokemon_id}/",
        timeout=15,
    )
    response.raise_for_status()
    rows.append((json.dumps(response.json()),))

with duckdb.connect("pokemon.duckdb") as db:
    # creates table raw_pokemon
    db.execute("CREATE OR REPLACE TABLE raw_pokemon (payload JSON)")
    db.executemany("INSERT INTO raw_pokemon VALUES (?)", rows)

print(f"Loaded {len(rows)} Pokémon")