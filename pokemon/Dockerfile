
FROM python:3.12-slim

# Set the working folder inside the image and for the running container
WORKDIR /app

# Install dbt core,DuckDB and requests while the image is being built
RUN python -m pip install --no-cache-dir \
    "dbt-core==1.11.0" "dbt-duckdb==1.11.1" requests

# Copies the py script, pipeline script, and dbt settings into /app
COPY ingest.py run_pipeline.sh dbt_project.yml profiles.yml ./

# Copies the SQL model folder into /app/models/
COPY models/ models/

CMD ["bash", "run_pipeline.sh"]


# BUILD IMAGE: docker build -t pokemon-pipeline ./pokemon
# RUN: docker run --rm pokemon-pipeline
# create a new container from the image, run your pipeline, and then remove the container.
# (this is a small job, so a fresh container starts with a clean DuckDB database each time)

