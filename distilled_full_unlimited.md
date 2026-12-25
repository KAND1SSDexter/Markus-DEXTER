# Sample §/TOC Architecture Spec — Distilled (full_unlimited)

> 1 Overview: This specification defines the Blueprint-First Hierarchical RAG Ingestion engine. It prioritizes document structure over arbitrary fixed-width cuts.

## Executive & Architecture Summary
- **1 Overview**: This specification defines the Blueprint-First Hierarchical RAG Ingestion engine. It prioritizes document structure over arbitrary fixed-width cuts.
- **1 Overview > 1.1 Scope**: Intermediate chunks stay strictly in memory. Only three final artifacts (llm_ready.md, skeleton.md, and blueprint.json) are produced.
- **1 Overview > § 2.1 Security Controls**: All LLM Map calls run concurrently with semaphore throttling and exponential backoff on HTTP 429 and transient 5xx responses. CharRange and LineRange offsets in blueprint.json enable O(1) parent-document reassembly directly from llm_ready.md.

## Knowledge-Base Rules (`RULE_ID` Schema)
- **KB-001** [INVARIANT] (1.1 Scope (L6–9)): Intermediate chunks stay strictly in memory. — *Check: Verify sec_1_1_scope [architecture_overview]*

## Ambiguities, Unresolved Referents & Contradictions
- 0 ambiguities or conflicting specs detected.

## Code Symbols & Cross-Section Dependencies
- No code symbols extracted.

## Quantitative Specs, Metrics & Domain Glossary
- **Specs & Metrics (1):** O(1)
- **Domain Terms (15):** This, Blueprint, First, Hierarchical, RAG, Ingestion, Intermediate, Only, llm_ready, All, LLM, Map, HTTP, CharRange, LineRange
- **Files, Paths & URLs (3):** llm_ready.md, skeleton.md, blueprint.json

## Distilled Q&A Context Pack
### Q1: What does "1 Overview" specify or implement?
This specification defines the Blueprint-First Hierarchical RAG Ingestion engine. It prioritizes document structure over arbitrary fixed-width cuts.

### Q2: What does "1.1 Scope" specify or implement?
Intermediate chunks stay strictly in memory. Only three final artifacts (llm_ready.md, skeleton.md, and blueprint.json) are produced. Rules: Intermediate chunks stay strictly in memory.

### Q3: What does "§ 2.1 Security Controls" specify or implement?
All LLM Map calls run concurrently with semaphore throttling and exponential backoff on HTTP 429 and transient 5xx responses. CharRange and LineRange offsets in blueprint.json enable O(1) parent-document reassembly directly from llm_ready.md.
