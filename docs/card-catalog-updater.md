
---

### `docs/card-catalog-updater.md`

```markdown
# Workflow B — Card Catalog Updater

## Purpose

Workflow B creates and maintains a structured catalog of credit-card reward rules.

It uses:

- A manually maintained list of card URLs.
- Firecrawl for web scraping.
- Gemini for structured extraction.
- Supabase for storage.

## Current testing flow

```text
Manual Trigger
      ↓
Code — Card URL List
      ↓
Firecrawl /scrape
      ↓
AI Agent + Gemini
      ↓
Structured Output Parser
      ↓
Code — Flatten + source_url
      ↓
Supabase → card_catalog