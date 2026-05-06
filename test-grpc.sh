#!/bin/bash
# Quick test script for gRPC server

echo "🧪 Testing Python gRPC Server"
echo "=============================="

# Check if gRPC files exist
if [ ! -f "media_processor_pb2.py" ] || [ ! -f "media_processor_pb2_grpc.py" ]; then
    echo "❌ gRPC files not found. Run: python3 -m grpc_tools.protoc -I../../packages/shared/proto --python_out=. --grpc_python_out=. ../../packages/shared/proto/media-processor.proto"
    exit 1
fi

echo "✅ gRPC files found"

# Check if required env vars are set
if [ -z "$MINIO_ENDPOINT" ]; then
    echo "⚠️  Warning: MINIO_ENDPOINT not set. Using default: http://localhost:9000"
    export MINIO_ENDPOINT="http://localhost:9000"
fi

if [ -z "$MINIO_ACCESS_KEY" ]; then
    echo "⚠️  Warning: MINIO_ACCESS_KEY not set. Using default: minioadmin"
    export MINIO_ACCESS_KEY="minioadmin"
fi

if [ -z "$MINIO_SECRET_KEY" ]; then
    echo "⚠️  Warning: MINIO_SECRET_KEY not set. Using default: minioadmin"
    export MINIO_SECRET_KEY="minioadmin"
fi

if [ -z "$MINIO_BUCKET" ]; then
    echo "⚠️  Warning: MINIO_BUCKET not set. Using default: postpal"
    export MINIO_BUCKET="postpal"
fi

echo ""
echo "🚀 Starting gRPC server on port 50053..."
echo "   Press Ctrl+C to stop"
echo ""

python3 grpc_server.py

