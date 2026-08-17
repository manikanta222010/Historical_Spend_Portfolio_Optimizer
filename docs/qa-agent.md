
---

### `docs/qa-agent.md`

```markdown
# Workflow C — Q&A Agent

## Purpose

Workflow C is the main agentic interface for the application.

It allows a user to ask natural-language questions about:

- Historical spending.
- Spending patterns.
- Semantically related transactions.
- Credit-card rewards.
- Which tracked card may best match the user's spending.

## Main flow

```text
Chat Trigger
      ↓
AI Agent + Gemini
      │
      ├── Tool 1: Postgres SQL
      │
      ├── Tool 2: Semantic Transaction Search
      │
      └── Tool 3: Card Catalog