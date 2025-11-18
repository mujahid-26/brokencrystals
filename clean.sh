 #!/bin/bash
# =====================================================
# Docker Cleanup Automation Script
# Description: Safely remove unused Docker containers, images, networks, and volumes.
# =====================================================

echo " Starting Docker system cleanup..."

# Step 1: Remove stopped containers
echo " Removing stopped containers..."
docker container prune -f

# Step 2: Remove dangling images (not tagged or used)
echo "  Removing unused images..."
docker image prune -a -f

# Step 3: Remove unused networks
echo " Removing unused networks..."
docker network prune -f

# Step 4: Remove unused volumes
echo " Removing unused volumes..."
docker volume prune -f

# Step 5: Remove build cache
echo " Cleaning Docker build cache..."
docker builder prune -a -f

# Step 6: Show disk usage summary
echo " Disk usage after cleanup:"
docker system df

echo " Docker cleanup complete!"
