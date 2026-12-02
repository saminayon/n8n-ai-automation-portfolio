-- Messenger Shop Bot: run this ONCE in Supabase → SQL Editor → New query → Run.
-- It creates the tables the bot uses. Running it again is safe (IF NOT EXISTS).

-- 1) Every message in and out. Used for: duplicate check (mid is unique),
--    the "no reply" monitor, and a full history you can read.
CREATE TABLE IF NOT EXISTS bot_messages (
  mid        text PRIMARY KEY,
  psid       text NOT NULL,
  direction  text NOT NULL CHECK (direction IN ('in', 'out')),
  text       text,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS bot_messages_psid_time ON bot_messages (psid, created_at);

-- 2) One row per customer: where they are in the order form, and whether a human has paused the bot.
CREATE TABLE IF NOT EXISTS bot_sessions (
  psid        text PRIMARY KEY,
  state       text NOT NULL DEFAULT '',
  data        jsonb NOT NULL DEFAULT '{}'::jsonb,
  pause_until timestamptz,
  updated_at  timestamptz NOT NULL DEFAULT now()
);

-- 3) Vector search for the knowledge base. n8n creates the shop_kb table itself on the first KB Loader run.
CREATE EXTENSION IF NOT EXISTS vector;
