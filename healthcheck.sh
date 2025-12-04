#!/bin/bash

echo "Checking Postgres..."
pg_isready -h localhost -p 5432

echo "Checking Redis..."
redis-cli ping

echo "Checking Qdrant..."
curl -s http://localhost:6333/health

echo "Health checks complete."
