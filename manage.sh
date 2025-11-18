 #!/bin/bash

# ================================================

# Docker Automation Script

# Description: Build, start, stop, and manage containers easily

# ================================================



# Set project name

PROJECT_NAME="secure-node-app"



# Check if docker-compose or docker compose is available

if command -v docker-compose &> /dev/null; then

  DC="docker-compose"

else

  DC="docker compose"

fi



# --- FUNCTIONS ---



# Show help message

show_help() {

  echo "Usage: ./manage.sh [COMMAND] [SERVICE]"

  echo ""

  echo "Commands:"

  echo "  up              Build and start all containers"

  echo "  build           Rebuild all containers"

  echo "  rebuild <svc>   Rebuild a specific service"

  echo "  restart <svc>   Restart a specific service"

  echo "  stop            Stop all containers"

  echo "  logs <svc>      Show logs for a service"

  echo "  status          Show running container status"

  echo "  help            Show this help message"

  echo ""

  echo "Examples:"

  echo "  ./manage.sh up"

  echo "  ./manage.sh rebuild api"

  echo "  ./manage.sh restart db"

}



# Build and start all containers

up_all() {

  echo "🚀 Building and starting all containers..."

  $DC up -d --build

}



# Rebuild a specific service

rebuild_service() {

  SERVICE=$1

  if [ -z "$SERVICE" ]; then

    echo " Please specify a service name. Example: ./manage.sh rebuild api"

    exit 1

  fi

  echo " Rebuilding service: $SERVICE..."

  $DC build --no-cache $SERVICE

  $DC up -d $SERVICE

}



# Restart a specific service

restart_service() {

  SERVICE=$1

  if [ -z "$SERVICE" ]; then

    echo " Please specify a service name. Example: ./manage.sh restart db"

    exit 1

  fi

  echo " Restarting service: $SERVICE..."

  $DC restart $SERVICE

}



# Stop all containers

stop_all() {

  echo " Stopping all containers..."

  $DC down

}



# Show logs

show_logs() {

  SERVICE=$1

  if [ -z "$SERVICE" ]; then

    echo " Showing all logs..."

    $DC logs -f

  else

    echo " Showing logs for service: $SERVICE"

    $DC logs -f $SERVICE

  fi

}



# Show status

show_status() {

  echo " Current container status:"

  $DC ps

}



# --- COMMAND HANDLER ---



COMMAND=$1

SERVICE=$2



case "$COMMAND" in

  up)

    up_all

    ;;

  build)

    echo "  Building all containers..."

    $DC build --no-cache

    ;;

  rebuild)

    rebuild_service $SERVICE

    ;;

  restart)

    restart_service $SERVICE

    ;;

  stop)

    stop_all

    ;;

  logs)

    show_logs $SERVICE

    ;;

  status)

    show_status

    ;;

  help|"")

    show_help

    ;;

  *)

    echo " Unknown command: $COMMAND"

    show_help

    ;;

esac
