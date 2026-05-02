#!/bin/bash
set -e

docker --version || { echo "Docker is not installed"; exit 1; }
git --version || { echo "Git is not installed"; exit 1; }

echo "Starting Orquestra..."

if [ ! -d "orquestra-backend" ]; then
  echo "Cloning backend..."
  git clone https://github.com/MartaCorVa/orquestra-backend.git
else
  echo "Backend already exists"
fi

if [ ! -d "orquestra-frontend" ]; then
  echo "Cloning frontend..."
  git clone https://github.com/MartaCorVa/orquestra-frontend.git
else
  echo "Frontend already exists"
fi

echo "Starting containers..."
docker compose up --build