#!/usr/bin/env bash
set -x
set -eo pipefail

# if a container is already publishing host port 6379, reuse it instead of launching a new one
RUNNING_CONTAINER=$(docker ps --filter 'publish=6379' --format '{{.ID}}')
if [[ -n $RUNNING_CONTAINER ]]; then
  echo >&2 "a container is already publishing port 6379, reusing it:"
  echo >&2 "${RUNNING_CONTAINER}"
  echo >&2 "Redis is ready to go!"
  exit 0
fi

# Launch Redis using Docker
docker run \
  -p "6379:6379" \
  -d \
  --name "redis_$(date '+%s')" \
  redis:6

>&2 echo "Redis is ready to go!"
