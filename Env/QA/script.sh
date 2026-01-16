#!/bin/sh
# Start.sh

echo "Running DB migrations..."
superset db upgrade

if superset fab list-users | grep -q admin; then
    echo "Admin user already exists. Skipping creation."
else
    echo "Creating admin user..."
    superset fab create-admin --username admin \
        --firstname Admin --lastname User \
        --email admin@example.com --password after@917admin
fi

echo "Initializing Superset..."
superset init
echo "Starting Superset server..."
