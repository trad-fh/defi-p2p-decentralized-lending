#!/bin/bash

# DeDeFi Development Setup Script

echo "🚀 Setting up DeDeFi development environment..."

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js 18+ is required. Current version: $(node -v)"
    exit 1
fi

echo "✅ Node.js version: $(node -v)"

# Install root dependencies
echo "📦 Installing root dependencies..."
npm install

# Setup contracts
echo "🔨 Setting up smart contracts..."
cd contracts
npm install
cp .env.example .env
echo "   ⚠️  Please update contracts/.env with your API keys"

# Setup relayer
echo "🔄 Setting up relayer service..."
cd ../relayer
npm install
cp .env.example .env
echo "   ⚠️  Please update relayer/.env with your database credentials"

# Setup frontend
echo "🎨 Setting up frontend..."
cd ../frontend
npm install
cp .env.example .env
echo "   ⚠️  Please update frontend/.env with your WalletConnect project ID"

# Create necessary directories
echo "📁 Creating additional directories..."
cd ..
mkdir -p contracts/contracts
mkdir -p contracts/scripts
mkdir -p contracts/test
mkdir -p relayer/src/matching
mkdir -p relayer/src/api
mkdir -p relayer/src/services
mkdir -p frontend/src/pages
mkdir -p frontend/src/components
mkdir -p frontend/src/hooks
mkdir -p frontend/public

echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Update environment variables in .env files"
echo "2. Run 'npm run dev' to start all services"
echo "3. Visit http://localhost:3000 for the frontend"
echo ""
echo "Happy coding! 🎉"