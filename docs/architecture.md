# Architecture

## Overview

Historical Spend & Portfolio Optimizer is an agentic AI application built with:

- n8n for workflow orchestration
- Google Drive for credit-card statement ingestion
- Gemini for transaction extraction and embeddings
- Firecrawl for credit-card web-page scraping
- Supabase/PostgreSQL for structured data and vector storage
- pgvector for semantic transaction search

The system is divided into three workflows.

```text
                         ┌──────────────────────────────┐
                         │ Workflow A                   │
                         │ Statement Ingestion          │
                         └──────────────┬───────────────┘
                                        │
                         ┌──────────────▼───────────────┐
                         │ Supabase                     │
                         │                              │
                         │ transactions                 │
                         │ transaction_embeddings       │
                         └──────────────┬───────────────┘
                                        │
                                        │
                         ┌──────────────▼───────────────┐
                         │ Workflow C                   │
                         │ Agentic Q&A                  │
                         └──────────────┬───────────────┘
                                        │
                         ┌──────────────▼───────────────┐
                         │ AI Agent                     │
                         │ Gemini Chat Model            │
                         └──────┬────────┬────────┬─────┘
                                │        │        │
                                ▼        ▼        ▼
                              SQL    Semantic   Card
                              Tool    Search    Catalog
                                       Tool       Tool
                                │        │        │
                                ▼        ▼        ▼
                         transactions  embeddings card_catalog


                         ┌──────────────────────────────┐
                         │ Workflow B                   │
                         │ Card Catalog Updater         │
                         └──────────────┬───────────────┘
                                        │
                                   Firecrawl
                                        │
                                     Gemini
                                        │
                                        ▼
                               Supabase card_catalog