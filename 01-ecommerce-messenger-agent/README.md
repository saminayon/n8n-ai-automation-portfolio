# E-Commerce AI Messenger Agent (n8n + RAG)

A production-style AI sales assistant for a Facebook Messenger clothing shop in Bangladesh, built as **8 modular n8n workflows**. It answers customers in English, Bengali or Banglish, looks up live prices, takes Cash-on-Delivery orders step by step, scores leads, and hands the chat to a human whenever needed — with a guard layer that blocks any reply containing numbers the tools didn't provide.

## Problem

Small Facebook shops answer the same questions all day (price, size, delivery, returns) and take orders by hand in chat. Replies are slow, prices get quoted wrong, and orders and leads get lost.

## Solution

A RAG-powered AI agent in n8n connected to the Messenger webhook. Shop policies live in a vector knowledge base, products and prices are read live from Google Sheets, and every order, lead and escalation is logged and emailed to the team.

## Key Features

- **RAG knowledge base** — delivery, payment, returns, size guide and contact info are embedded with **Gemini Embeddings** into **Supabase pgvector**; the agent answers policy questions only from what it retrieves.
- **Live product lookup** — prices, sizes, colours and stock are always re-read from Google Sheets, never from chat memory.
- **Step-by-step order flow** — a stateful order tool (session stored in Postgres) collects the order, then appends it to an `Orders` sheet and emails the team.
- **Zero-hallucination guard** — a code node checks every number in the agent's reply (including Bengali digits) against tool results; unsupported prices or dates are blocked and the team is alerted instead.
- **30-minute human takeover** — when a staff member replies from the Page, the bot pauses for that customer for 30 minutes.
- **Lead capture & scoring** — interested-but-not-buying customers are saved as hot / warm / cold leads; hot leads trigger an email.
- **Escalation** — angry customers, order problems or unanswered questions are routed to the team by email.
- **Duplicate protection** — every Messenger message ID is logged; repeated webhook events are ignored.
- **Monitoring** — an error workflow emails any failure, a 15-minute schedule flags unanswered messages, and undelivered replies trigger an alert.
- **Multilingual** — replies in the customer's language (English, Bengali, Banglish).

## Architecture

| Workflow | Role |
|---|---|
| `1-main-rag-agent` | Messenger webhook (verify + receive), dedupe, session & pause check, AI agent (OpenRouter) with tools, reply guard |
| `2-sub-send-reply` | Sends the reply via Meta Graph API, logs it, emails if delivery fails |
| `3-tool-order-step` | Stateful order form → Google Sheets `Orders` + email |
| `4-tool-product-lookup` | Live product facts from Google Sheets `Products` |
| `5-tool-save-lead` | Lead scoring → Google Sheets `Leads` + hot-lead email |
| `6-tool-alert-team` | Human escalation email |
| `7-kb-loader` | Loads the `Knowledge` sheet into Supabase pgvector |
| `8-errors-and-monitor` | Error alerts + 15-minute unanswered-message monitor |
| `0-supabase-setup.sql` | Creates message-log and session tables, enables pgvector |

## Tech Stack

n8n (self-hosted, Docker) · Meta Messenger Webhooks & Graph API · OpenRouter (LLM) · n8n AI Agent with tool calling · Google Gemini Embeddings · Supabase (Postgres + pgvector) · Postgres chat memory · Google Sheets · Gmail · JavaScript code nodes

## Setup

1. Run `workflows/0-supabase-setup.sql` in the Supabase SQL editor.
2. Import workflows 2–8 first, then `1-main-rag-agent`, and link each tool / Execute Workflow node to its sub-workflow.
3. Add your credentials (OpenRouter, Gemini, Postgres/Supabase, Google Sheets, Gmail, Meta Page token).
4. Replace the placeholders: `PASTE_YOUR_SHOP_DATA_SHEET_URL`, `PASTE_YOUR_ALERT_EMAIL`, `PASTE_YOUR_META_APP_ID`, `CHANGE_ME_TO_A_LONG_SECRET`.
5. Run `7-kb-loader` once, set `8-errors-and-monitor` as the error workflow, then activate.

> No API keys, tokens, sheet IDs or customer data are included in these files.
