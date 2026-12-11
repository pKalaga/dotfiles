# Technical Writing Standards and Ranking

This document ranks the ISO and developer-documentation standards behind the `tech-writing` skill and always-on `copilot-instructions.md`.
Each rule in the skill traces back to one or more standards in this ranking.

## Ranking criteria

Standards are ranked by three criteria:
1. **Authority and longevity:** Formal international standard or widely adopted industry benchmark.
2. **Engineering fit:** Applicability to READMEs, RFCs, architecture docs, API references, and code comments.
3. **LLM enforceability:** How reliably an LLM can follow the rule without subjective judgment.

## Ranked standards

| Rank | Standard | Publisher / Scope | Why it ranks here | Rules extracted into this skill |
| :--- | :--- | :--- | :--- | :--- |
| **1** | **ISO 24495-1:2023** (*Plain Language — Governing principles and guidelines*) | ISO (International) | Defines the gold-standard 4-pillar test for human comprehension: *Relevant, Findable, Understandable, Usable*. | BLUF opening, audience focus, scannable headings, concrete examples, self-check audit pillars. |
| **2** | **Google Developer Documentation Style Guide** | Google | Most complete, unambiguous developer-specific rulebook with concrete syntax, voice, and formatting guidance. | Active voice, second person (`you`), present tense, condition-before-action, sentence case headings, `` `code` `` vs **UI** formatting, descriptive links. |
| **3** | **MDN Web Docs Writing Style Guide** | Mozilla / Open Web Docs | Best reference for accessible, global, layout-independent technical prose and clean heading hierarchy. | No bumping headings, no single subsections, inclusive terminology (`allowlist`/`denylist`, `main`/`replica`, `placeholder`), no positional words (`above`/`below`/`here`), straight quotes. |
| **4** | **ISO/IEC/IEEE 26514:2022** (*Design and development of information for users*) | ISO / IEC / IEEE | Formal software-engineering standard for task-oriented documentation structure, prerequisites, and verification. | Preconditions before procedures, explicit limits/non-goals, verifiable outcomes after steps. |
| **5** | **ASD-STE100 Issue 9 (2025)** (*Simplified Technical English*) | Aerospace, Security and Defence Industries Association of Europe | Strictest empirical standard for eliminating sentence-level ambiguity for global and non-native readers. | Target <= 20 words/sentence (<= 25 in explanations), one action per numbered step, one consistent term per concept. |
| **6** | **Diátaxis** | Daniele Procida (adopted by Django, Ubuntu, Cloudflare, Python) | Cleanest structural taxonomy for preventing mixed-intent documentation walls. | Strict separation of *Tutorial*, *How-To Guide*, *Reference*, and *Explanation* sections. |
| **7** | **Microsoft Writing Style Guide** | Microsoft | Strong complementary guidance for concise, bias-free, scannable prose and eliminating patronizing filler. | Remove minimizers (`simply`, `just`, `easily`, `obviously`) and throat-clearing openers. |
| **8** | **WCAG 2.2** (*Web Content Accessibility Guidelines — Readable & Navigable*) | W3C | Formal accessibility baseline ensuring prose works with screen readers and assistive technology. | Expand acronyms on first use, descriptive link text, structured lists/tables, layout-free references. |

## How the standards work together

No single standard covers every layer of developer writing. This skill layers them cleanly by responsibility:

- **Information architecture (macro):** Diátaxis + ISO/IEC/IEEE 26514:2022 decide *what kind of document* you write and *what sections* it needs.
- **Comprehension test (meso):** ISO 24495-1:2023 governs whether a reader finds and understands the answer in 5 seconds.
- **Sentence precision (micro):** ASD-STE100 Issue 9 eliminates ambiguity through strict sentence budgets and fixed terminology.
- **Developer conventions (surface):** Google Developer Documentation Style Guide + MDN Web Docs govern voice, tone, headings, code/UI markup, and inclusive wording.

## Priority order for conflict resolution

When two standards disagree on a wording choice, resolve them in this exact order:
1. **Accuracy:** Preserve technical correctness, constraints, and API contracts.
2. **Clarity:** Eliminate ambiguity before trimming words.
3. **Scannability:** Favor headings, lists, and tables over dense prose.
4. **Brevity:** Remove remaining words that carry no meaning.
