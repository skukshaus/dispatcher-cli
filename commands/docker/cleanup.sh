#!/usr/bin/env bash
set -e

echo "📦 Bereinige Container, Images, Netzwerke und Build Cache..."
docker system prune --all --force

echo
echo "💾 Bereinige sämtliche ungenutzten Volumes..."
docker volume prune --all --force

echo
echo "📊 Docker Speicherverbrauch:"
docker system df

echo
echo "🎉 Docker Housekeeping abgeschlossen!"