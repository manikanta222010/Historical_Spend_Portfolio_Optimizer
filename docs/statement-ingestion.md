
---

### `docs/statement-ingestion.md`

```markdown
# Workflow A — Statement Ingestion

## Purpose

Workflow A converts a credit-card statement PDF into:

1. Structured transaction records.
2. Semantic transaction embeddings.

The workflow is event-driven through Google Drive.

## Flow

```text
Google Drive Trigger
        ↓
Download File
        ↓
Extract From File
        ↓
AI Agent + Gemini
        ↓
Structured Output Parser
        ↓
Code
        ↓
Supabase → transactions
        ↓
Code → Prepare Embedding Text
        ↓
Gemini Embedding API
        ↓
Code → Prepare Vector Record
        ↓
Supabase → transaction_embeddings