###############################################
# Stage 1 — Build + prepare production deps
###############################################
FROM node:20-bullseye-slim AS builder

# Install required build tools only here (not in final image)
RUN apt-get update && apt-get install -y \
    python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

# Work directory inside container
WORKDIR /app

# Copy ONLY package files to leverage caching
COPY package*.json ./

# Install ALL dependencies (dev + prod)
RUN npm ci

# Copy full project source
COPY . .

# Build TypeScript → JavaScript output (dist/)
RUN npm run build

# Remove dev dependencies and keep only production deps
RUN npm prune --production



###############################################
# Stage 2 — Production, Secure, Minimal
###############################################
FROM node:20-bullseye-slim

# Environment for optimized performance
ENV NODE_ENV=production

# Create non-root user for security
RUN useradd -m appuser

# App directory
WORKDIR /app

# Copy ONLY what is needed for runtime
COPY package*.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist

# Switch to non-root user
USER appuser

# Expose NestJS app port
EXPOSE 3000

# Start the application
CMD ["node", "dist/main.js"]

