#!/bin/bash

# Script de monitoreo para PhotoQuince
# Monitorea el estado de los servicios durante y después de la actualización

# Configuración
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MONITOR_LOG="${SCRIPT_DIR}/logs/monitor_$(date +%Y%m%d_%H%M%S).log"
REFRESH_INTERVAL=5

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Función de logging para monitor
monitor_log() {
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$MONITOR_LOG"
}

# Función para limpiar la pantalla y mostrar header
show_header() {
    clear
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║                    MONITOR PHOTOQUINCE                       ║${NC}"
    echo -e "${CYAN}║                  $(date '+%Y-%m-%d %H:%M:%S')                ║${NC}"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo
}

# Función para obtener estado de contenedores
get_container_status() {
    echo -e "${BLUE}📦 ESTADO DE CONTENEDORES:${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Header de la tabla
    printf "%-25s %-15s %-15s %-20s %-15s\n" "CONTAINER" "STATUS" "HEALTH" "PORTS" "UPTIME"
    echo "────────────────────────────────────────────────────────────────────────────────────"

    # Obtener información de contenedores
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | tail -n +2 | while IFS=$'\t' read -r name status ports; do
        # Determinar color basado en estado
        if echo "$status" | grep -q "Up"; then
            status_color="${GREEN}"
            status_symbol="✅"
        else
            status_color="${RED}"
            status_symbol="❌"
        fi

        # Obtener información de salud si está disponible
        health=$(docker inspect "$name" --format='{{.State.Health.Status}}' 2>/dev/null || echo "N/A")
        if [ "$health" = "healthy" ]; then
            health="${GREEN}healthy${NC}"
        elif [ "$health" = "unhealthy" ]; then
            health="${RED}unhealthy${NC}"
        else
            health="${YELLOW}N/A${NC}"
        fi

        # Extraer tiempo de funcionamiento
        uptime=$(echo "$status" | grep -o "Up [^)]*" | sed 's/Up //')

        printf "${status_symbol} %-23s ${status_color}%-13s${NC} %-23s %-20s %-15s\n" \
            "$name" "${status%% (*}" "$health" "$ports" "$uptime"

        monitor_log "Container $name: $status"
    done
    echo
}

# Función para mostrar uso de recursos
show_resource_usage() {
    echo -e "${BLUE}💻 USO DE RECURSOS:${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Header de la tabla
    printf "%-25s %-10s %-10s %-15s %-15s\n" "CONTAINER" "CPU %" "MEM %" "MEM USAGE" "NET I/O"
    echo "────────────────────────────────────────────────────────────────────────────────"

    # Obtener estadísticas de recursos (timeout para evitar bloqueos)
    timeout 10 docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemPerc}}\t{{.MemUsage}}\t{{.NetIO}}" | tail -n +2 | while IFS=$'\t' read -r name cpu mem mem_usage net_io; do
        # Determinar color basado en uso de CPU
        if [[ ${cpu%\%} =~ ^[0-9]+$ ]] && [ "${cpu%\%}" -gt 80 ]; then
            cpu_color="${RED}"
        elif [[ ${cpu%\%} =~ ^[0-9]+$ ]] && [ "${cpu%\%}" -gt 50 ]; then
            cpu_color="${YELLOW}"
        else
            cpu_color="${GREEN}"
        fi

        # Determinar color basado en uso de memoria
        if [[ ${mem%\%} =~ ^[0-9]+$ ]] && [ "${mem%\%}" -gt 80 ]; then
            mem_color="${RED}"
        elif [[ ${mem%\%} =~ ^[0-9]+$ ]] && [ "${mem%\%}" -gt 60 ]; then
            mem_color="${YELLOW}"
        else
            mem_color="${GREEN}"
        fi

        printf "%-25s ${cpu_color}%-8s${NC} ${mem_color}%-8s${NC} %-15s %-15s\n" \
            "$name" "$cpu" "$mem" "$mem_usage" "$net_io"

        monitor_log "Resource usage $name: CPU=$cpu MEM=$mem"
    done 2>/dev/null || echo "⚠️  No se pudieron obtener estadísticas de recursos"
    echo
}

# Función para mostrar logs recientes
show_recent_logs() {
    echo -e "${BLUE}📋 LOGS RECIENTES (últimas 5 líneas por servicio):${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    local services=("photoquince-frontend" "photoquince-backend" "photoquince-backoffice" "photoquince-nginx")

    for service in "${services[@]}"; do
        echo -e "${YELLOW}🔸 $service:${NC}"
        docker-compose logs --tail=3 "$service" 2>/dev/null | sed 's/^/  /' || echo "  ⚠️  No hay logs disponibles"
        echo
    done
}

# Función para mostrar conectividad
check_connectivity() {
    echo -e "${BLUE}🌐 VERIFICACIÓN DE CONECTIVIDAD:${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Verificar puerto 80 (nginx)
    if curl -sf http://localhost:80 > /dev/null 2>&1; then
        echo -e "✅ ${GREEN}Puerto 80 (Nginx)${NC} - Respondiendo"
        monitor_log "Connectivity check: Port 80 OK"
    else
        echo -e "❌ ${RED}Puerto 80 (Nginx)${NC} - No responde"
        monitor_log "Connectivity check: Port 80 FAILED"
    fi

    # Verificar puerto 3306 (MySQL)
    if nc -z localhost 3306 2>/dev/null; then
        echo -e "✅ ${GREEN}Puerto 3306 (MySQL)${NC} - Accesible"
        monitor_log "Connectivity check: Port 3306 OK"
    else
        echo -e "❌ ${RED}Puerto 3306 (MySQL)${NC} - No accesible"
        monitor_log "Connectivity check: Port 3306 FAILED"
    fi

    # Verificar resolución DNS interna
    if docker exec photoquince-frontend nslookup photoquince-backend > /dev/null 2>&1; then
        echo -e "✅ ${GREEN}DNS Interno${NC} - Funcionando"
        monitor_log "Connectivity check: Internal DNS OK"
    else
        echo -e "❌ ${RED}DNS Interno${NC} - Problemas"
        monitor_log "Connectivity check: Internal DNS FAILED"
    fi

    echo
}

# Función para mostrar información del sistema
show_system_info() {
    echo -e "${BLUE}🖥️  INFORMACIÓN DEL SISTEMA:${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Uso de disco
    df_output=$(df -h / | tail -1)
    disk_usage=$(echo "$df_output" | awk '{print $5}' | sed 's/%//')
    disk_info=$(echo "$df_output" | awk '{print $3"/"$2" ("$5")"}')

    if [ "$disk_usage" -gt 90 ]; then
        disk_color="${RED}"
    elif [ "$disk_usage" -gt 80 ]; then
        disk_color="${YELLOW}"
    else
        disk_color="${GREEN}"
    fi

    echo -e "💿 Disco: ${disk_color}$disk_info${NC}"

    # Memoria
    mem_info=$(free -h | grep '^Mem:' | awk '{print $3"/"$2}')
    echo -e "🧠 Memoria: ${GREEN}$mem_info${NC}"

    # Load average
    load_avg=$(uptime | awk -F'load average:' '{print $2}')
    echo -e "⚡ Load Average:${GREEN}$load_avg${NC}"

    # Número de contenedores corriendo
    running_containers=$(docker ps -q | wc -l)
    echo -e "📦 Contenedores activos: ${GREEN}$running_containers${NC}"

    echo
}

# Función principal del monitor
monitor_main() {
    # Crear directorio de logs si no existe
    mkdir -p "$(dirname "$MONITOR_LOG")"

    monitor_log "Monitor iniciado"

    echo -e "${GREEN}🚀 Monitor PhotoQuince iniciado${NC}"
    echo -e "${BLUE}📝 Log del monitor: $MONITOR_LOG${NC}"
    echo -e "${YELLOW}⏹️  Presiona Ctrl+C para salir${NC}"
    echo

    while true; do
        show_header
        get_container_status
        show_resource_usage
        check_connectivity
        show_system_info

        echo -e "${CYAN}⏱️  Próxima actualización en $REFRESH_INTERVAL segundos... (Ctrl+C para salir)${NC}"

        sleep $REFRESH_INTERVAL
    done
}

# Función para mostrar ayuda
show_help() {
    echo "Monitor PhotoQuince - Sistema de monitoreo en tiempo real"
    echo
    echo "Uso: $0 [OPCIÓN]"
    echo
    echo "Opciones:"
    echo "  -h, --help     Mostrar esta ayuda"
    echo "  -i, --interval Intervalo de actualización en segundos (default: 5)"
    echo "  -l, --logs     Mostrar ubicación del archivo de log"
    echo
    echo "El monitor muestra:"
    echo "  • Estado de contenedores Docker"
    echo "  • Uso de recursos (CPU, memoria)"
    echo "  • Conectividad de servicios"
    echo "  • Información del sistema"
    echo
}

# Procesar argumentos de línea de comandos
while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)
            show_help
            exit 0
            ;;
        -i|--interval)
            REFRESH_INTERVAL="$2"
            shift 2
            ;;
        -l|--logs)
            echo "Log del monitor: $MONITOR_LOG"
            exit 0
            ;;
        *)
            echo "Opción desconocida: $1"
            show_help
            exit 1
            ;;
    esac
done

# Validar intervalo
if ! [[ "$REFRESH_INTERVAL" =~ ^[0-9]+$ ]] || [ "$REFRESH_INTERVAL" -lt 1 ]; then
    echo -e "${RED}Error: El intervalo debe ser un número entero mayor a 0${NC}"
    exit 1
fi

# Manejo de señales
trap 'echo -e "\n${YELLOW}Monitor detenido por el usuario${NC}"; monitor_log "Monitor stopped by user"; exit 0' INT TERM

# Ejecutar monitor
monitor_main