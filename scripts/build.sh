#!/bin/bash

set -e

echo "🔨 Building CoolPi..."

# Check if we're in the right directory
if [ ! -f "Cargo.toml" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

# Build the project
echo "📦 Building Rust project..."
cargo build --release

echo "✅ Build completed successfully!"
echo "📍 Binary location: ./target/release/coolpi"

# Check if we can access GPIO (Raspberry Pi check)
if [ -c "/dev/gpiomem" ]; then
    echo "🍓 Raspberry Pi detected - GPIO access available"
else
    echo "⚠️  Warning: GPIO device not found - you may need to run on a Raspberry Pi for full functionality"
fi

echo ""
echo "🚀 To run the application:"
echo "   sudo ./target/release/coolpi"
echo ""
echo "🐳 To build with Docker:"
echo "   ./scripts/docker-build.sh"