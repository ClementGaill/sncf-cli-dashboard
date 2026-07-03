#!/bin/bash

print_header() {
    local train_num=$1
    local C_CYAN=$'\033[1;36m'
    local C_RESET=$'\033[0m'
    local C_BOLD=$'\033[1m'

    cat << EOF
                                             __   __
                                             /'   \`\\
                                            Y.     .Y
${C_CYAN}${C_BOLD} 🚄 TRAIN ${train_num:-SNCF}${C_RESET}                 _______    \\\`. .'/
                   ,-------------'======="--""""-""""---.
             __,=+'-------------------------------------|p
          .-/__|_]_]  :"/:""""""""""""""""""""""""""""""|'
       ,-'__________[];/_;_____________________T G V____|
     ,".../_|___________________________________________|
    (_>        ,-------.                     ,-------.  |
     \`-._____.'(_)\`='(_)\\_7___7___7___7__7_.'(_)\`='(_)\\_/
EOF
}

progress_bar() {
    local p=${1:-0}
    local p_int=${p%.*} 
    local w=40
    local f=$((p_int*w/100))
    local e=$((w-f))
    
    local C_BLUE=$'\033[1;34m'
    local C_GRAY=$'\033[1;30m'
    local C_RESET=$'\033[0m'
    local C_BOLD=$'\033[1m'
    
    echo ""
    printf "${C_BOLD}Progression     ${C_RESET}: ${C_BLUE}["
    [[ $f -gt 0 ]] && printf "%0.s█" $(seq 1 $f)
    [[ $e -gt 0 ]] && printf "${C_GRAY}%0.s░${C_BLUE}" $(seq 1 $e)
    printf "]${C_RESET} ${C_BOLD}%3s%%${C_RESET}\n" "$p_int"
    echo ""
}

draw_route() {
    local data="$1"
    local passed=$(echo "$data" | get_stations_passed)
    local current=$(echo "$data" | get_station_current)
    local future=$(echo "$data" | get_stations_future)
    
    echo -e "\033[1m🚉 Itinéraire\033[0m"
    
    while IFS= read -r station; do
        # On limite le nom à 60 caractères pour éviter le line-wrap
        [[ -n "$station" ]] && echo -e "   \033[1;32m✓\033[0m \033[90m${station:0:60}\033[0m"
    done <<< "$passed"
    
    [[ -n "$current" ]] && echo -e "   \033[1;36m►\033[0m \033[1;36m${current:0:60}\033[0m"
    
    while IFS= read -r station; do
        [[ -n "$station" ]] && echo -e "   \033[1;30m○\033[0m ${station:0:60}"
    done <<< "$future"
    echo ""
}

draw_telemetry() {
    local speed=${1%.*} 
    local alt=${2%.*}
    local wifi_q=$3
    local devices=$4
    local bar=$5
    local next_stop=$6
    
    # Raccourci le "Prochain arrêt" à 15 caractères + "." si trop long (ex: "Paris - Montpar.")
    local ns_short="${next_stop:0:15}"
    [[ ${#next_stop} -gt 15 ]] && ns_short="${ns_short:0:14}."
    
    local bar_text="\033[1;32mFluide\033[0m"
    [[ "$bar" == "false" ]] && bar_text="\033[1;31mAttente\033[0m"
    
    echo -e "\033[1m📊 Télémétrie & Services\033[0m"
    printf "   %-15s : \033[1;33m%-15s\033[0m | %-12s : \033[1;32m%s\033[0m\n" "Vitesse" "${speed:-0} km/h" "Qualité WiFi" "${wifi_q:-0}/5"
    printf "   %-15s : \033[1;33m%-15s\033[0m | %-12s : \033[1;36m%s\033[0m\n" "Altitude" "${alt:-0} m" "Appareils" "${devices:-0}"
    printf "   %-15s : \033[1;35m%-15s\033[0m | %-12s : %b\n" "Prochain Arrêt" "${ns_short:-Terminus}" "Bar SNCF" "${bar_text}"
}