## Historical Spend & Portfolio Optimizer

An agentic AI application that analyzes a user's historical credit-card spending and compares it with credit-card reward programs to provide personalized insights and recommendations.

The system uses **n8n, Gemini, Supabase/PostgreSQL, pgvector, Google Drive, and Firecrawl**.

It is built around three workflows:

* **Statement Ingestion:** Converts credit-card statement PDFs into structured transactions and semantic embeddings.
* **Card Catalog Updater:** Collects credit-card reward information from selected official card pages and stores it in a structured catalog.
* **Agentic Q&A:** Uses an AI agent with SQL, semantic search, and card-catalog tools to answer spending questions and recommend cards based on the user's spending pattern.

The goal is to move from generic credit-card advice to **recommendations based on actual spending behavior**.
