#!/bin/bash

api_get() {
    local endpoint="$1"
    curl -s "$API_SNCF$endpoint"
}

get_train_details() {
    api_get "/router/api/train/details"
}

get_train_gps() {
    api_get "/router/api/train/gps"
}

get_wifi_stats() {
    api_get "/router/api/connection/statistics"
}

get_bar() {
    api_get "/router/api/bar/attendance"
}

get_graph() {
    api_get "/router/api/train/graph"
}