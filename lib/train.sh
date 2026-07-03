#!/bin/bash

get_train_details() {
    curl -s "https://wifi.sncf/router/api/train/details"
}

get_train_gps() {
    curl -s "https://wifi.sncf/router/api/train/gps"
}

#!/bin/bash

get_train_details() {
    curl -s "https://wifi.sncf/router/api/train/details"
}

get_train_gps() {
    curl -s "https://wifi.sncf/router/api/train/gps"
}

train_progress() {
    jq -r '.stops
        | map(select(.progress != null))
        | map(.progress.progressPercentage)
        | last'
}

# STATIONS (SAFE PIPE VERSION)
get_stations_passed() {
    jq -r '.stops[]?
        | select(.progress.progressPercentage == 100)
        | .label'
}

get_stations_future() {
    # Exclut la première station (Current) pour n'afficher que les vraies futures
    jq -r '.stops[]?
        | select(.progress.progressPercentage < 100)
        | .label' | tail -n +2
}

get_station_current() {
    # 'head' doit être exécuté par Bash, pas par jq
    jq -r '.stops[]?
        | select(.progress.progressPercentage < 100)
        | .label' | head -n 1
}