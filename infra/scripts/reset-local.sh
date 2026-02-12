#!/bin/bash
# Reset local infrastructure (stop, remove volumes, start)
docker-compose -f docker-compose.local.yml down -v
docker-compose -f docker-compose.local.yml up -d
