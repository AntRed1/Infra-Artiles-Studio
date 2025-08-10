#!/bin/bash

# Script de actualización segura para PhotoQuince
# Autor: Sistema PhotoQuince
# Fecha: $(date +"%Y-%m-%d")

set -e  # Salir si cualquier comando falla

# Configuración
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/logs"
LOG_FILE="${LOG_DIR}/update_$(date +%Y%m%d_%H%M%S).log"
BACKUP_DIR="${SCRIPT_DIR}/backups/$(date +%Y%m%d_%H%M%S)"
COMPOSE_FILE="${SCRIPT_DIR}/docker-compose.yml"
ENV_FILE="${SCRIPT_DIR}/.env"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función de logging
log() {
    local level=$1
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    # Escribir al archivo de log
    echo "[$timestamp] [$level] $message" >> "$LOG_FILE"

    # Mostrar en consola con colores
    case $level in
        "INFO")
            echo -e "${BLUE}[$timestamp] [INFO]${NC} $message"
            ;;
        "WARN")
            echo -e "${YELLOW}[$timestamp] [WARN]${NC} $message"
            ;;
        "ERROR")
            echo -e "${RED}[$timestamp] [ERROR]${NC} $message"
            ;;
        "SUCCESS")
            echo -e "${GREEN}[$timestamp] [SUCCESS]${NC} $message"
            ;;
        *)
            echo "[$timestamp] [$level] $message"
            ;;
    esac
}

# Función para crear directorios necesarios
create_directories() {
    log "INFO" "Creando directorios necesarios..."
    mkdir -p "$LOG_DIR"
    mkdir -p "$BACKUP_DIR"
    log "SUCCESS" "Directorios creados: $LOG_DIR, $BACKUP_DIR"
}

# Función para verificar prerrequisitos
check_prerequisites() {
    log "INFO" "Verificando prerrequisitos..."

    if ! command -v docker &> /dev/null; then
        log "ERROR" "Docker no está instalado"
        exit 1
    fi

    if ! docker compose version &> /dev/null; then
        log "ERROR" "Docker Compose (comando 'docker compose') no está disponible"
        exit 1
    fi

    if [ ! -f "$COMPOSE_FILE" ]; then
        log "ERROR" "Archivo docker-compose.yml no encontrado en $COMPOSE_FILE"
        exit 1
    fi

    if [ ! -f "$ENV_FILE" ]; then
        log "ERROR" "Archivo .env no encontrado en $ENV_FILE"
        exit 1
    fi

    log "SUCCESS" "Todos los prerrequisitos están disponibles"
}

# Función para hacer backup
create_backup() {
    log "INFO" "Creando backup de configuración actual..."

    # Backup de archivos de configuración
    cp "$COMPOSE_FILE" "$BACKUP_DIR/"
    cp "$ENV_FILE" "$BACKUP_DIR/"

    # Backup de volúmenes de base de datos si existen
    if docker volume ls | grep -q photoquince; then
        log "INFO" "Haciendo backup de volúmenes de base de datos..."
        docker run --rm \
            -v photoquince_mysql_data:/source:ro \
            -v "$BACKUP_DIR":/backup \
            alpine \
            tar czf /backup/mysql_data_backup.tar.gz -C /source . || log "WARN" "No se pudo hacer backup de la base de datos"
    fi

    log "SUCCESS" "Backup creado en $BACKUP_DIR"
}

# Función para verificar salud de servicios
check_service_health() {
    local service_name=$1
    local max_attempts=30
    local attempt=1

    log "INFO" "Verificando salud del servicio $service_name..."

    while [ $attempt -le $max_attempts ]; do
        if docker compose ps | grep "$service_name" | grep -q "Up"; then
            log "SUCCESS" "Servicio $service_name está corriendo (intento $attempt/$max_attempts)"
            return 0
        fi

        log "INFO" "Esperando que $service_name esté listo... (intento $attempt/$max_attempts)"
        sleep 10
        ((attempt++))
    done

    log "ERROR" "Servicio $service_name no pudo iniciarse después de $max_attempts intentos"
    return 1
}

# Función para obtener imágenes actualizadas
pull_new_images() {
    log "INFO" "Descargando nuevas imágenes..."

    local images=(
        "antred1/photoquince-frontend:latest"
        "antred1/photoquince-backend:latest"
        "antred1/photoquince-backoffice:latest"
    )

    for image in "${images[@]}"; do
        log "INFO" "Descargando $image..."
        if docker pull "$image"; then
            log "SUCCESS" "Imagen $image descargada correctamente"
        else
            log "ERROR" "Falló la descarga de $image"
            return 1
        fi
    done

    log "SUCCESS" "Todas las imágenes descargadas correctamente"
}

# Función para actualizar servicios uno por uno
update_services() {
    log "INFO" "Iniciando actualización de servicios..."

    # Servicios en orden de actualización (backend primero, luego frontend)
    local services=("photoquince-backend" "photoquince-frontend" "photoquince-backoffice")

    for service in "${services[@]}"; do
        log "INFO" "Actualizando servicio: $service"

        # Parar el servicio específico
        log "INFO" "Deteniendo $service..."
        docker compose stop "$service"

        # Remover el contenedor
        log "INFO" "Removiendo contenedor antiguo de $service..."
        docker compose rm -f "$service"

        # Iniciar el servicio con la nueva imagen
        log "INFO" "Iniciando $service con nueva imagen..."
        docker compose up -d "$service"

        # Verificar que el servicio esté corriendo
        if check_service_health "$service"; then
            log "SUCCESS" "Servicio $service actualizado correctamente"
        else
            log "ERROR" "Falló la actualización de $service"
            log "ERROR" "Iniciando rollback..."
            rollback
            exit 1
        fi

        # Esperar un poco entre actualizaciones
        log "INFO" "Esperando 15 segundos antes de continuar..."
        sleep 15
    done

    log "SUCCESS" "Todos los servicios actualizados correctamente"
}

# Función de rollback
rollback() {
    log "WARN" "Iniciando proceso de rollback..."

    # Restaurar archivos de configuración
    if [ -d "$BACKUP_DIR" ]; then
        log "INFO" "Restaurando archivos de configuración..."
        cp "$BACKUP_DIR/docker-compose.yml" "$COMPOSE_FILE" 2>/dev/null || log "WARN" "No se pudo restaurar docker-compose.yml"
        cp "$BACKUP_DIR/.env" "$ENV_FILE" 2>/dev/null || log "WARN" "No se pudo restaurar .env"

        # Reiniciar servicios con configuración anterior
        log "INFO" "Reiniciando servicios con configuración anterior..."
        docker compose down
        docker compose up -d

        log "SUCCESS" "Rollback completado"
    else
        log "ERROR" "No se encontró directorio de backup para rollback"
    fi
}

# Función para limpiar imágenes antiguas
cleanup_old_images() {
    log "INFO" "Limpiando imágenes antiguas..."

    # Remover imágenes no utilizadas
    docker image prune -f

    log "SUCCESS" "Limpieza completada"
}

# Función para verificar el estado final
verify_deployment() {
    log "INFO" "Verificando estado final del despliegue..."

    # Mostrar estado de contenedores
    log "INFO" "Estado actual de contenedores:"
    docker compose ps | while read -r line; do
        log "INFO" "$line"
    done

    # Verificar conectividad básica
    log "INFO" "Verificando conectividad de servicios..."

    # Verificar nginx
    if curl -sf http://localhost:80 > /dev/null; then
        log "SUCCESS" "Nginx respondiendo correctamente"
    else
        log "WARN" "Nginx no está respondiendo en puerto 80"
    fi

    log "INFO" "Verificación completada"
}

# Función principal
main() {
    log "INFO" "=== INICIANDO ACTUALIZACIÓN PHOTOQUINCE ==="
    log "INFO" "Timestamp: $(date)"
    log "INFO" "Usuario: $(whoami)"
    log "INFO" "Directorio: $(pwd)"

    # Crear directorios
    create_directories

    # Verificar prerrequisitos
    check_prerequisites

    # Crear backup
    create_backup

    # Mostrar estado actual
    log "INFO" "Estado actual de contenedores:"
    docker compose ps | while read -r line; do
        log "INFO" "$line"
    done

    # Confirmar actualización
    echo
    echo -e "${YELLOW}¿Deseas continuar con la actualización? (y/N)${NC}"
    read -r confirm

    if [[ ! $confirm =~ ^[Yy]$ ]]; then
        log "INFO" "Actualización cancelada por el usuario"
        exit 0
    fi

    # Ejecutar actualización
    pull_new_images
    update_services
    cleanup_old_images
    verify_deployment

    log "SUCCESS" "=== ACTUALIZACIÓN COMPLETADA EXITOSAMENTE ==="
    log "INFO" "Log guardado en: $LOG_FILE"
    log "INFO" "Backup guardado en: $BACKUP_DIR"

    echo
    echo -e "${GREEN}✅ Actualización completada exitosamente!${NC}"
    echo -e "${BLUE}📝 Log del proceso: $LOG_FILE${NC}"
    echo -e "${BLUE}💾 Backup guardado en: $BACKUP_DIR${NC}"
}

# Manejo de señales para cleanup
trap 'log "WARN" "Script interrumpido por el usuario"; exit 130' INT TERM

# Ejecutar función principal
main "$@"