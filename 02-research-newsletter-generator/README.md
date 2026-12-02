# Multi-Agent Research & Newsletter Generator

An automated content pipeline in **n8n** where multiple AI agents research a topic, structure the findings and produce a formatted newsletter.

## Problem

Writing a research-based newsletter by hand means collecting sources, summarising them and formatting the final issue — time-consuming and inconsistent from issue to issue.

## Solution

A multi-agent n8n workflow where each agent has one job (research → structure → format). Agents pass data to each other using **strict JSON Schema structured outputs**, so every step receives clean, predictable data.

## Key Features

- **Multi-agent design** — separate agents for research, structuring and formatting.
- **JSON Schema structured outputs** — reliable parsing between steps; no broken or free-form responses.
- **OpenRouter** — flexible access to multiple LLM providers from one integration.
- **Consistent output** — every newsletter follows the same structure and format.

## Tech Stack

n8n (self-hosted, Docker) · OpenRouter · JSON Schema Structured Outputs

> Workflow export coming soon.
