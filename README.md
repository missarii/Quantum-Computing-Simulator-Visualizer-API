# Quantum Computing Simulator & Visualizer

A comprehensive Quantum Computing Simulator and Visualizer with NestJS API and React Frontend.

## Project Structure

```
├── apps/
│   ├── api/              # NestJS API backend
│   │   ├── src/
│   │   │   ├── auth/         # Authentication module
│   │   │   ├── users/        # User management
│   │   │   ├── projects/     # Project management
│   │   │   ├── circuits/     # Quantum circuit management
│   │   │   ├── experiments/  # Experiment tracking
│   │   │   ├── simulations/  # Simulation jobs
│   │   │   └── prisma.service.ts
│   │   ├── prisma/       # Prisma schema and migrations
│   │   └── package.json
│   └── web/              # React frontend (Next.js)
│       ├── app/          # App entry point
│       ├── components/   # UI components
│       ├── features/     # Feature modules
│       ├── hooks/        # Custom React hooks
│       ├── lib/          # Utility libraries
│       ├── stores/       # State management (Zustand)
│       └── package.json
├── services/
│   └── quantum-engine/   # Quantum simulation engine
│       └── app/
├── infrastructure/
│   ├── docker/           # Docker compose and configs
│   └── nginx/            # Reverse proxy config
├── tests/                # Test files
├── quantum-tests/        # Quantum simulation tests
└── docs/                 # Documentation
```

## Prerequisites

- Node.js 20.x
- Docker & Docker Compose
- PostgreSQL 16.x
- npm or yarn

## Quick Start

### 1. Clone the repository
```bash
git clone https://github.com/missarii/Quantum-Computing-Simulator-Visualizer-API.git
cd Quantum-Computing-Simulator-Visualizer
```

### 2. Install dependencies
```bash
npm install
```

### 3. Set up environment variables
```bash
cp .env.example .env
# Edit .env with your configuration
```

### 4. Start PostgreSQL with Docker
```bash
cd infrastructure/docker
docker-compose up -d postgres redis
```

### 5. Run Prisma migrations
```bash
cd apps/api
npx prisma migrate dev --name init
npx prisma generate
```

### 6. Start the development server
```bash
# From the root directory
npm run start:dev
```

## API Endpoints

### Authentication
- `POST /auth/login` - User login
- `POST /auth/register` - User registration

### Projects
- `GET /projects` - List all projects
- `POST /projects` - Create a new project
- `GET /projects/:id` - Get project by ID
- `PUT /projects/:id` - Update project
- `DELETE /projects/:id` - Delete project

### Circuits
- `GET /circuits` - List all circuits
- `POST /circuits` - Create a new circuit
- `GET /circuits/:id` - Get circuit by ID
- `PUT /circuits/:id` - Update circuit
- `DELETE /circuits/:id` - Delete circuit

### Experiments
- `GET /experiments` - List experiments
- `POST /experiments` - Create an experiment
- `GET /experiments/:id` - Get experiment by ID

### Simulations
- `POST /simulations` - Create a simulation job
- `GET /simulations/jobs` - List user's jobs
- `GET /simulations/jobs/:id` - Get job details

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| DATABASE_URL | PostgreSQL connection string | - |
| JWT_SECRET | Secret for JWT signing | - |
| PORT | API server port | 3000 |
| REDIS_URL | Redis connection string | localhost:6379 |

## Testing

```bash
# Run unit tests
npm test

# Run e2e tests
npm run test:e2e

# Run with coverage
npm test -- --coverage
```

## Docker

```bash
# Start all services
docker-compose up -d

# Stop all services
docker-compose down

# View logs
docker-compose logs -f
```

## Architecture

The project follows a modular architecture with:

- **API Layer**: NestJS with Prisma ORM
- **Quantum Engine**: Core simulation logic
- **Frontend**: Next.js with React 19
- **Database**: PostgreSQL with Prisma

## Development

### Project Modules

1. **Users Module**: User authentication and management
2. **Projects Module**: Organizes circuits and experiments
3. **Circuits Module**: Quantum circuit definitions
4. **Experiments Module**: Experiment tracking
5. **Simulations Module**: Simulation job management
6. **Auth Module**: JWT authentication

### Quantum Circuit Model

```prisma
model Circuit {
  id                String    @id @default(uuid())
  name              String
  description       String?
  qubitCount        Int
  classicalBitCount Int
  status            CircuitStatus @default(DRAFT)
  circuitConfig     Json?
  createdAt         DateTime  @default(now())
  updatedAt         DateTime  @updatedAt
}
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests
5. Submit a pull request

## License

MIT License

## Author

Quantum Lab Team# Dummy PR Demo
