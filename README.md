# OldWest API

REST and GraphQL API services powering the OldWest platform.

## Stack

| Layer | Technology |
|-------|-----------|
| Runtime | Node.js 22 |
| Framework | Fastify |
| Language | TypeScript |
| Database | PostgreSQL 16 |
| Cache | Redis 7 |
| ORM | Drizzle ORM |
| Auth | JWT + OAuth2 |
| Payments | EtherBranch API |

## Quick Start

```bash
git clone https://github.com/oldwest/oldwest-api.git
cd oldwest-api
npm install
cp .env.example .env
docker compose up -d postgres redis
npm run db:migrate
npm run db:seed
npm run dev
```

API available at [http://localhost:4000](http://localhost:4000).

## API Documentation

- OpenAPI spec: [oldwest-openapi](https://github.com/oldwest/oldwest-openapi)
- Postman collection: [oldwest-postman](https://github.com/oldwest/oldwest-postman)
- Interactive docs: [docs.oldwest.dev/api](https://docs.oldwest.dev/api)

## Project Structure

```
oldwest-api/
├── src/
│   ├── modules/
│   │   ├── auth/           # Authentication & sessions
│   │   ├── users/          # User profiles
│   │   ├── communities/    # Community management
│   │   ├── content/        # Posts, comments
│   │   ├── chat/           # Real-time messaging
│   │   ├── rewards/        # Contribution & reward engine
│   │   ├── donations/      # Donation infrastructure
│   │   ├── moderation/     # Content moderation
│   │   └── webhooks/       # GitHub, EtherBranch webhooks
│   ├── plugins/            # Fastify plugins
│   ├── middleware/         # Auth, rate limiting
│   └── lib/                # Shared utilities
├── migrations/             # Database migrations
├── seeds/                  # Development seed data
└── tests/                  # Integration tests
```

## Key Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | `/v1/auth/github` | GitHub OAuth login |
| GET | `/v1/users/me` | Current user profile |
| POST | `/v1/wallets/link` | Initiate EtherBranch linking |
| GET | `/v1/communities` | List communities |
| POST | `/v1/communities` | Create community |
| POST | `/v1/contributions` | Record contribution |
| POST | `/v1/rewards/approve` | Approve reward (maintainer) |
| POST | `/v1/donations/addresses` | Create donation address |
| POST | `/v1/webhooks/github` | GitHub webhook handler |
| POST | `/v1/webhooks/etherbranch` | EtherBranch webhook handler |

## Development

```bash
npm run dev           # Start with hot reload
npm run db:migrate    # Run migrations
npm run db:seed       # Seed development data
npm run test          # Run tests
npm run test:integration  # Integration tests
```

## Seed Data

Development seed includes:
- 10 test users with linked GitHub accounts
- 5 communities with sample posts
- Sample contributions and reward records
- Test EtherBranch wallet links (mock)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).
