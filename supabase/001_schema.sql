-- =========================================================
-- 1. pgvector extension
-- =========================================================

create extension if not exists vector;


-- =========================================================
-- 2. Transactions
-- =========================================================

create table if not exists transactions (
  id uuid primary key default gen_random_uuid(),
  user_id text not null default 'default_user',
  txn_date date,
  merchant text,
  amount numeric(12,2),
  category text,
  source_file text not null,
  created_at timestamptz default now()
);


-- =========================================================
-- 3. Transaction embeddings
-- =========================================================

create table if not exists transaction_embeddings (
  id uuid primary key default gen_random_uuid(),
  transaction_id uuid references transactions(id) on delete cascade,
  embedding vector(1536),
  created_at timestamptz default now()
);


-- =========================================================
-- 4. Card catalog
-- =========================================================

create table if not exists card_catalog (
  id uuid primary key default gen_random_uuid(),
  card_name text not null,
  issuer text,
  category text,
  reward_rate numeric(5,2),
  annual_fee numeric(10,2),
  source_url text,
  updated_at timestamptz default now(),
  unique(card_name, category)
);


-- =========================================================
-- 5. Prevent duplicate transaction embeddings
-- =========================================================

create unique index if not exists
idx_transaction_embeddings_transaction_id
on transaction_embeddings(transaction_id);