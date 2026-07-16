# Contributing to PIGGS Live Archive

## Before You Start

**Read the Data Integrity Rules** in [README.md](./README.md)

Our core mission is accuracy. All data must be:
- ✅ Verifiable from credible sources
- ✅ Transparent about confidence level
- ✅ Marked as unknown if not confirmed
- ✅ Never estimated or assumed

## How to Contribute

### 1. Report Missing or Incorrect Data

Create an Issue with:
- Performance date and venue
- What's missing or incorrect
- Link to source(s)
- Confidence level assessment

### 2. Submit Verified Live Performance Data

Before submitting:
1. Gather sources (minimum 1 official or 2 credible sources)
2. Record all fields you can verify
3. Mark unknown fields as "Unknown" with explanation
4. Include source URLs and access dates

### 3. Code Contributions

#### Setup
```bash
git clone https://github.com/tabuchiwelding-png/piggs-live-archive.git
cd piggs-live-archive
pnpm install
```

#### Branch Convention
```
feature/description        - New feature
fix/description            - Bug fix
docs/description           - Documentation
data/description           - Data additions
refactor/description       - Code refactor
```

#### Before Committing
```bash
# Lint
pnpm lint

# Type check
pnpm typecheck

# Test
pnpm test

# Build
pnpm build
```

#### Commit Message Convention
```
type(scope): description

- type: feat, fix, docs, data, refactor, chore, test
- scope: database, api, frontend, auth, etc.
- description: Clear, concise summary

Examples:
feat(database): Add setlist schema
data(lives): Add Q3 2024 performances with sources
fix(frontend): iPhone Safari compatibility
```

## Data Submission Guidelines

### Required Fields
- ✅ Performance date
- ✅ Venue name
- ✅ Performance type (concert, festival, streaming, etc.)
- ✅ Minimum 1 credible source
- ✅ Confidence level (1-5)
- ✅ Verification status (confirmed, unconfirmed, rumored)

### Optional Fields
- Setlist (only if verified)
- Attendance (only if from official source)
- Capacity details (only if verified)
- Notes and special information

### Capacity Data

If submitting capacity information, provide:
```json
{
  "official_capacity": 500,
  "standing_capacity": null,
  "seated_capacity": 500,
  "estimated_range": "300-500",
  "source": "venue_official_website",
  "source_url": "https://example.com",
  "accessed_date": "2026-07-16"
}
```

### Sold Out Status

Use precise categories:
- `SOLD_OUT` - Confirmed all tickets sold
- `SCHEDULED_ENDED` - Sales period ended before performance
- `SALES_CLOSED` - Sales closed but not explicitly sold out
- `EVENT_FINISHED` - Event completed (not a presale status)
- `UNKNOWN` - Status unknown

**Never assume SOLD OUT**. If unsure, use UNKNOWN.

### Source Guidelines

**Tier 1 Sources** (Always acceptable):
- Official PIGGS social media
- Official record label announcements
- Major Japanese music publications (Natalie, Billboard Japan)
- Venue official websites

**Tier 2 Sources** (With verification):
- Moderated fan wikis
- Music databases (Discogs, MusicBrainz)
- Concert review aggregators

**Tier 3 Sources** (Supplementary only):
- Fan Twitter/blogs (must cite specific post)
- Reddit discussions (with context)

**Never use as source**:
- Unverified fan speculation
- AI-generated content
- Deleted/archived pages without evidence

## Code Style

### Frontend (React)
- TypeScript required
- Mobile-first CSS
- Functional components with hooks
- Props typing required
- JSDoc for complex functions

### Backend (Node.js)
- TypeScript required
- Zod schemas for validation
- Comprehensive error handling
- Request/response logging
- Database migrations for schema changes

### Database
- SQL migrations (numbered sequentially)
- Transaction support for multi-step operations
- Audit logging for data changes
- Foreign key constraints
- NOT NULL constraints where appropriate

## Testing Requirements

- Unit tests for business logic
- Integration tests for API endpoints
- Component tests for UI
- E2E tests for critical paths
- Minimum 80% code coverage

## Pull Request Process

1. **Create branch** from `main`
2. **Make changes** with clear commits
3. **Update tests** - all tests must pass
4. **Update docs** if adding features
5. **Submit PR** with:
   - Clear title and description
   - Link to related issues
   - Screenshot of UI changes (if applicable)
   - Confirmation that tests pass

## Code Review

Reviewers will check:
- ✅ Data integrity (for data changes)
- ✅ Test coverage
- ✅ Mobile responsiveness
- ✅ Accessibility (WCAG 2.1 AA)
- ✅ Performance
- ✅ Security (no secrets in code)
- ✅ Documentation

## Questions?

Open an issue with the `question` label or discuss in comments.

---

**Thank you for contributing!** 🐷
