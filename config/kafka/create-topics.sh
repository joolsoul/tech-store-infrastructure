#!/bin/bash

KAFKA_BIN="/opt/kafka/bin"
BOOTSTRAP_SERVER="kafka:9092"

echo "Waiting for Kafka to be fully ready..."
sleep 5

echo "Creating topics..."

# События пользователей (просмотры, добавление в избранное)
$KAFKA_BIN/kafka-topics.sh --create \
  --bootstrap-server $BOOTSTRAP_SERVER \
  --topic user.events \
  --partitions 3 \
  --replication-factor 1 \
  --if-not-exists

# События заказов
$KAFKA_BIN/kafka-topics.sh --create \
  --bootstrap-server $BOOTSTRAP_SERVER \
  --topic order.events \
  --partitions 3 \
  --replication-factor 1 \
  --if-not-exists

# Триггер предвычисления рекомендаций
$KAFKA_BIN/kafka-topics.sh --create \
  --bootstrap-server $BOOTSTRAP_SERVER \
  --topic recommendation.trigger \
  --partitions 3 \
  --replication-factor 1 \
  --if-not-exists

# Агрегированные взаимодействия для ML
$KAFKA_BIN/kafka-topics.sh --create \
  --bootstrap-server $BOOTSTRAP_SERVER \
  --topic interaction.events \
  --partitions 3 \
  --replication-factor 1 \
  --if-not-exists

echo "Listing all topics:"
$KAFKA_BIN/kafka-topics.sh --list --bootstrap-server $BOOTSTRAP_SERVER

echo "Topic creation complete!"