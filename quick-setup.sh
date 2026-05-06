#!/bin/bash
# Quick setup script for Python service

set -e

echo "🚀 PostPal Python Service - Quick Setup"
echo "========================================"

# Check if venv exists
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
fi

# Activate venv
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install/upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip

# Install dependencies
echo "📥 Installing dependencies..."
pip install -r requirements.txt

# Generate gRPC files
echo "🔨 Generating gRPC files..."
if [ -f "../../packages/shared/proto/media-processor.proto" ]; then
    python -m grpc_tools.protoc \
        -I../../packages/shared/proto \
        --python_out=. \
        --grpc_python_out=. \
        ../../packages/shared/proto/media-processor.proto
    echo "✅ gRPC files generated successfully"
else
    echo "⚠️  Warning: Proto file not found at ../../packages/shared/proto/media-processor.proto"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "To start the services:"
echo "  Flask API:    python app.py"
echo "  gRPC Server:  python grpc_server.py"
echo ""
echo "Or use the dev script:"
echo "  ./start-dev.sh"

