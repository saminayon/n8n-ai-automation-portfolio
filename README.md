# AI & Workflow Automation Portfolio — Ayon Samin Yaser

AI & Workflow Automation Specialist building AI agents and automation pipelines with **n8n**, **LLMs** and **RAG**.

📧 ayon230@gmail.com · 🔗 [LinkedIn](https://linkedin.com/in/ayon-samin-yaser-2386a324a)

## Projects

| # | Project | What it does | Stack |
|---|---------|--------------|-------|
| 1 | [E-Commerce AI Messenger Agent](./01-ecommerce-messenger-agent) | 8-workflow Messenger sales agent: RAG answers, live prices, step-by-step COD orders, lead scoring, zero-hallucination guard, 30-min human takeover, monitoring | n8n, OpenRouter, Gemini Embeddings, Supabase pgvector, Google Sheets, Gmail, Meta Graph API |
| 2 | [Multi-Agent Research & Newsletter Generator](./02-research-newsletter-generator) | Multi-agent pipeline that researches a topic, structures the findings and formats a newsletter | n8n, OpenRouter, JSON Schema structured outputs |
| 3 | [OPUS — Interactive AI Web App](./03-opus-ai-web-app) | Interactive brick-sales web app with live floor builder, Stress Lab and visualizer — **Top 80 National Finalist, Grameenphone Academy AI Bootcamp** | AI coding agent, no-code |

## Tech Stack

- **Automation & Orchestration:** n8n (self-hosted via Docker), REST APIs, Webhooks, JSON Schema Structured Outputs, Ngrok
- **AI & LLMs:** OpenAI (GPT-4o-mini), Google Gemini (Gemini 3.5 Flash, Gemini Vision), Anthropic Claude, OpenRouter, Ollama (Llama 3.1)
- **RAG & Databases:** Pinecone, Supabase (pgvector), Embeddings
- **Data:** Python (pandas), Excel

## How to use the workflows

1. In n8n, go to **Workflows → Import from File** and select the `.json` files from a project's `workflows/` folder.
2. Re-create the credentials (OpenRouter, Gemini, Supabase, Google Sheets, Gmail, etc.) in your own n8n instance.
3. Replace the `PASTE_YOUR_...` placeholders with your own values — each project README has setup steps.

> No API keys, tokens, sheet IDs or customer data are included in the exported workflows.
