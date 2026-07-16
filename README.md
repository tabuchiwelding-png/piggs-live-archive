# 🐷 PIGGS LIVE ARCHIVE

A production-ready, mobile-first web application archiving live performances by PIGGS (Produce Idol Go to world is Good Society), a Japanese alternative idol group.

## 🎯 Mission

Build the most complete PIGGS live archive possible with:
- **Never fabricated data** - Every live has verified sources
- **Complete transparency** - Confidence levels, verification status on all data
- **Unknown remains unknown** - No assumptions or estimations
- **Mobile-first design** - Perfect on iPhone Safari and Android
- **Progressive Web App** - Installable and works offline

## 📋 Data Integrity Rules

### Core Principles
1. ✅ Every event contains sources and confidence levels
2. ✅ Verification status explicitly tracked
3. ✅ Unknown information marked (never estimated)
4. ✅ Capacity fields comprehensive (official, standing, seated, ranges with sources)
5. ✅ Sold out status properly categorized (SOLD OUT, Scheduled Ended, Sales Closed, Event Finished, Unknown)
6. ✅ All graphs traceable to raw events

### Source Types & Reliability

**Tier 1 (Highly Reliable):**
- Official PIGGS channels
- Official record labels / Pour Lui
- Major Japanese music news sites

**Tier 2 (Reliable):**
- Fan wikis with active moderation
- Concert venue official websites
- Music databases

**Tier 3 (Supplementary):**
- Fan Twitter/blogs with references
- Concert review sites

**Tier 4 (Anecdotal):**
- Fan comments and unverified posts

## 🏗️ Architecture

### Phase 1: Foundation (Current)
- Project setup & configuration
- PostgreSQL database with strict validation
- Authentication system (JWT)
- Mobile-first React UI
- PWA support

### Phase 2: Archives
- Live performance archive
- Venue archive
- Tour archive

### Phase 3: Analytics
- Interactive analytics dashboard
- Maps integration
- Timeline visualization

### Phase 4: Admin
- Admin dashboard
- CSV import/export
- Source management UI

## 🚀 Quick Start

### Prerequisites
- Node.js 20.11.0 (see `.nvmrc`)
- PostgreSQL 15+
- pnpm

### Installation

```bash
# Install dependencies
pnpm install

# Set up environment
cp .env.example .env

# Initialize database
cd backend
pnpm db:setup

# Run development server
cd backend && pnpm dev   # Terminal 1
cd frontend && pnpm dev  # Terminal 2
```

## 📁 Project Structure

```
piggs-live-archive/
├── frontend/          # React mobile-first UI
├── backend/           # Node.js/Express API
├── database/          # SQL migrations & seeds
├── docs/              # Documentation
└── scripts/           # Build & deployment scripts
```

## 🧪 Testing & Quality

```bash
# Lint code
pnpm lint

# Type check
pnpm typecheck

# Run tests
pnpm test

# Build for production
pnpm build
```

## 📖 Documentation

- [Data Model](./docs/database-schema.md)
- [API Endpoints](./docs/api.md)
- [Contributing](./CONTRIBUTING.md)
- [Source Verification Guide](./docs/source-verification.md)

## 🔒 Data Privacy

This application respects user privacy:
- No tracking or analytics on users
- No personal data collection
- Open source (transparency)
- GDPR compliant

## 📄 License

MIT License - See LICENSE file

## 🤝 Contributing

Contributions are welcome! Please:
1. Read [CONTRIBUTING.md](./CONTRIBUTING.md)
2. Verify all sources before submitting
3. Include confidence levels and verification status
4. Reference official sources when possible

---

**Status:** Phase 1 - Foundation
**Last Updated:** 2026-07-16
