#!/bin/bash

# Утилита для проверки готовности всех инфраструктурных сервисов

set -e

echo "Checking infrastructure services..."

# PostgreSQL
echo -n "PostgreSQL... "
until docker exec tech-store-postgres pg_isready -U techstore > /dev/null 2>&1; do
  sleep 1
done
echo "OK"

# Redis
echo -n "Redis... "
until docker exec tech-store-redis redis-cli ping > /dev/null 2>&1; do
  sleep 1
done
echo "OK"

# Kafka
echo -n "Kafka... "
until docker exec tech-store-kafka /opt/kafka/bin/kafka-broker-api-versions.sh \
  --bootstrap-server localhost:9092 > /dev/null 2>&1; do
  sleep 1
done
echo "OK"

echo ""
echo "All infrastructure services are ready!"
echo ""
echo "Connection details:"
echo "  PostgreSQL: localhost:5432 (techstore/techstore_secret)"
echo "  Redis:      localhost:6379"
echo "  Kafka:      localhost:9094"
echo "  Kafka UI:   http://localhost:8180"