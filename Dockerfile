FROM rust:1.88-bookworm AS builder

# Install necessary system dependencies
RUN apt-get update && apt-get install -y \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Split up steps to cache dependencies without caching the build.
# Copy dependency files
COPY Cargo.toml Cargo.lock* ./

# Create a dummy main.rs to build dependencies
RUN mkdir src && echo "fn main() {}" > src/main.rs
RUN echo "" > src/lib.rs

# Build dependencies (this layer will be cached)
RUN cargo build --release
RUN rm src/main.rs
RUN rm src/lib.rs

# Copy source code
COPY src ./src

# Build the actual application
RUN touch src/main.rs && cargo build --release

FROM debian:bookworm-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN useradd -m -u 1000 coolpi

# Set working directory
WORKDIR /app

# Copy the binary from builder stage
COPY --from=builder /app/target/release/coolpi ./coolpi

# Copy configuration file
COPY config.toml ./config.toml

# Change ownership
RUN chown -R coolpi:coolpi /app

# Switch to non-root user
USER coolpi

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8080/status || exit 1

# Run the application
CMD ["./coolpi"]