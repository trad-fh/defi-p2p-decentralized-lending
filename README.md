# DeDeFi - Decentralized P2P Lending Platform

차입자 우선 P2P 대출 플랫폼으로 과담보와 예대마진을 최소화하는 탈중앙화 시스템

## 🚀 Quick Start

### Prerequisites
- Node.js 20+
- npm or yarn
- PostgreSQL (for relayer)
- Redis (for caching)

### Installation

```bash
# Clone repository
git clone https://github.com/yourusername/dedefi.git
cd dedefi

# Install dependencies
npm install

# Set up environment variables
cp contracts/.env.example contracts/.env
cp relayer/.env.example relayer/.env
cp frontend/.env.example frontend/.env
```

### Development

```bash
# Run all services
npm run dev

# Or run individually:
npm run dev:contracts  # Hardhat node
npm run dev:relayer   # Relayer API
npm run dev:frontend  # Next.js app
```

## 📁 Project Structure

```
dedefi/
├── contracts/         # Solidity smart contracts
│   ├── contracts/     # Contract source files
│   ├── scripts/       # Deployment scripts
│   └── test/          # Contract tests
│
├── relayer/           # Matching algorithm service
│   ├── src/
│   │   ├── matching/  # Knapsack optimization
│   │   ├── api/       # REST endpoints
│   │   └── services/  # Business logic
│   └── test/          # Service tests
│
├── frontend/          # Next.js web application
│   ├── src/
│   │   ├── pages/     # Application pages
│   │   ├── components/# React components
│   │   └── hooks/     # Custom hooks
│   └── public/        # Static assets
│
└── docs/              # Documentation
```

## 🧪 Testing

```bash
# Test contracts
cd contracts && npm test

# Test relayer
cd relayer && npm test

# Test with coverage
npm run test:coverage
```

## 📦 Deployment

### 1. Deploy Contracts

```bash
cd contracts

# Deploy to local network
npm run deploy:localhost

# Deploy to Sepolia testnet
npm run deploy:sepolia
```

### 2. Start Relayer

```bash
cd relayer
npm run build
npm start
```

### 3. Deploy Frontend

```bash
cd frontend
npm run build
npm start
```

## 🔧 Configuration

### Smart Contracts
- Network: Ethereum / Sepolia
- Solidity: 0.8.20
- Framework: Hardhat

### Relayer Service
- Runtime: Node.js 20
- Language: TypeScript
- Database: PostgreSQL
- Cache: Redis

### Frontend
- Framework: Next.js 14
- Language: TypeScript
- Web3: wagmi/viem
- Styling: TailwindCSS

## 📚 Documentation

- [Architecture Overview](docs/architecture.md)
- [Smart Contract Documentation](docs/contracts.md)
- [API Documentation](docs/api.md)
- [User Guide](docs/user-guide.md)

## 🤝 Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔗 Links

- [Website](https://dedefi.xyz)
- [Documentation](https://docs.dedefi.xyz)
- [Discord](https://discord.gg/dedefi)
- [Twitter](https://twitter.com/dedefi)

## ⚠️ Disclaimer

This software is in alpha stage. Use at your own risk. Not audited for production use.