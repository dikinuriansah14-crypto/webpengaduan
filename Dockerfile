# Build stage
FROM golang:1.21-alpine AS builder

WORKDIR /app

# Install build dependencies for SQLite
RUN apk add --no-cache gcc musl-dev

# Copy go mod files
COPY backend/go.mod backend/go.sum ./
RUN go mod download

# Copy source code
COPY backend/ .

# Build binary
RUN CGO_ENABLED=1 GOOS=linux go build -a -installsuffix cgo -o pengaduan-server .

# Final stage
FROM alpine:latest

WORKDIR /app

# Install ca-certificates for HTTPS
RUN apk --no-cache add ca-certificates

# Copy binary from builder
COPY --from=builder /app/pengaduan-server .

# Copy frontend and admin static files
COPY frontend/ /app/frontend/
COPY admin/ /app/admin/

# Environment defaults
ENV PORT=8081
ENV JWT_SECRET=""
ENV DATABASE_URL=""
ENV SQLITE_PATH="/app/data/pengaduan.db"
ENV CORS_ORIGINS="*"
ENV FRONTEND_PATH="/app/frontend"
ENV ADMIN_PATH="/app/admin"

# Create data directory for SQLite
RUN mkdir -p /app/data

# Expose port
EXPOSE 8081

# Run
CMD ["./pengaduan-server"]

