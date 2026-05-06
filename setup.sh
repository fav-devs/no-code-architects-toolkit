#!/bin/bash

# NCA Toolkit Setup Script
echo "🚀 Setting up No-Code Architects Toolkit..."

# Check if Python 3.8+ is available
python3 --version
if [ $? -ne 0 ]; then
    echo "❌ Python 3 is required but not installed."
    exit 1
fi

# Create virtual environment
echo "📦 Creating virtual environment..."
python3 -m venv venv

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📥 Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# Set up environment
echo "⚙️  Setting up environment..."
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "✅ .env file created. Please update with your configuration."
fi

echo "✅ NCA Toolkit setup complete!"
echo ""
echo "To start the service:"
echo "  cd apps/nca-toolkit"
echo "  source venv/bin/activate"
echo "  python app.py"
echo ""
echo "Or use the dev script:"
echo "  pnpm dev --filter=@sociona/nca-toolkit"

