# KodNestCareers

Local-first career management platform built as a modular monolith with worker architecture.

## Quick Local Setup

### Prerequisites

- Node.js >= 18
- pnpm >= 9
- Docker & Docker Compose

### Setup Steps

1. Install dependencies:
   ```bash
   pnpm install
   ```

2. Copy environment variables:
   ```bash
   cp .env.example .env
   ```

3. Start local infrastructure:
   ```bash
   ./infra/scripts/up-local.sh
   ```

4. Run database migrations:
   ```bash
   cd packages/db
   pnpm prisma migrate dev
   ```

5. Start development servers:
   ```bash
   pnpm dev
   ```

## Project Structure

- `apps/web` - Next.js web application
- `apps/worker` - Background job worker
- `packages/db` - Prisma database schema and client
- `packages/modules` - Feature modules (DDD structure)
- `packages/ai-gateway` - AI provider abstraction layer
- `packages/events` - Event system and outbox pattern
- `packages/shared` - Shared utilities and types
- `packages/config` - Configuration management

## Development

- `pnpm dev` - Start all dev servers
- `pnpm build` - Build all packages
- `pnpm test` - Run all tests
- `pnpm lint` - Lint all packages

## Infrastructure

Local infrastructure runs via Docker Compose:
- Postgres (port 5432)
- Redis (port 6379)
- Mailpit (ports 1025, 8025)

See `infra/scripts/` for management scripts.
