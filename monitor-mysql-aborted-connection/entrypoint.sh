#!/bin/bash
# Set the host kernel parameter (requires privileged execution)
sysctl -w vm.max_map_count=262144

# Run the original Elasticsearch entrypoint script
exec /usr/local/bin/docker-entrypoint.sh "$@"