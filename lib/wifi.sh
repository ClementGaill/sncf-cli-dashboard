#!/bin/bash

wifi_quality() {
    jq -r '.quality'
}

wifi_devices() {
    jq -r '.devices'
}

bar_status() {
    jq -r '.isBarQueueEmpty'
}