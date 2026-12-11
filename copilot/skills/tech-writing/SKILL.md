---
name: tech-writing
description: Draft, rewrite, or audit technical documentation, READMEs, RFCs, architecture notes, PR descriptions, and code comments using ISO 24495-1:2023, ISO/IEC/IEEE 26514:2022, ASD-STE100 Issue 9, Google Developer Documentation Style Guide, and MDN Web Docs standards. Use when the user asks to write, polish, simplify, or audit technical writing for clarity and human readability.
---

# Technical Writing Skill (ISO + Google + MDN)

Produce clear, unambiguous, human-readable engineering documentation grounded in:
- **ISO 24495-1:2023** (Plain Language: *Relevant, Findable, Understandable, Usable*)
- **ISO/IEC/IEEE 26514:2022** (Software user documentation structure and task orientation)
- **ASD-STE100 Issue 9** (Simplified Technical English: strict sentence length and single-meaning terminology)
- **Google Developer Documentation Style Guide** (active voice, second person, condition-first instructions, code/UI formatting)
- **MDN Web Docs Writing Style Guide** (scannable hierarchy, inclusive terminology, layout-independent references)

For the full ranked rationale and rule-to-standard traceability table, read [STANDARDS.md](STANDARDS.md).

Resolve rule conflicts in strict order: **Accuracy > Clarity > Scannability > Brevity**.
Never drop constraints, numbers, edge cases, or API contracts during a rewrite; flag missing facts instead of inventing them.
Never alter exact API symbols, CLI flags, quoted errors, or code syntax to satisfy prose rules.

---

## Step 1: Identify mode and Diátaxis type

Determine which mode the request requires:
- **Draft:** Create new technical prose from notes, code, or an outline.
- **Rewrite:** Revise existing text to improve clarity and structure while keeping every technical fact intact.
- **Audit:** Review existing text and report concrete violations with exact replacements.
- **Code comments:** Explain *why* a design choice, invariant, or concurrency rule exists (never restate obvious syntax).

Assign **one primary Diátaxis type** before writing (do not mix types in one section):

| Type | Reader goal | Required structure |
| :--- | :--- | :--- |
| **Tutorial** | Learn by doing | Outcome upfront -> Prerequisites -> Small verified steps -> What you learned |
| **How-To Guide** | Solve one specific task | Goal -> Preconditions -> Numbered single-action steps -> Verification command |
| **Reference** | Look up exact facts | Concise summary -> Signatures/parameters/tables -> Edge cases -> Minimal example |
| **Explanation** | Understand *why* and trade-offs | BLUF thesis -> Mental model or diagram -> Concrete example -> Trade-offs and limits |

---

## Step 2: Apply the 4-pillar ISO 24495-1 + Google/MDN ruleset

Apply these four pillars during drafting, rewriting, and auditing.

### Pillar 1 — Relevant (Audience and scope)
- Lead with the **Bottom Line Up Front (BLUF)** in 1–2 sentences.
- State preconditions before procedures and state explicit trade-offs or non-goals for recommendations.
- Cut background history that does not help the reader complete the task or make the decision.

### Pillar 2 — Findable (Visual and structural hierarchy)
- Limit paragraphs to **1–3 sentences (max 4 rendered lines)**.
- Use descriptive, **sentence-case** headings that tell the reader what the section answers.
- Never place two headings back-to-back without introductory text (*no bumping heads*).
- Never create a single subsection under a heading (use 0 or 2+ subsections).
- Use numbered lists for ordered sequences, bullet lists for unordered sets, and tables for multi-attribute comparisons.
- Anchor abstract sections with a diagram, table, or runnable command.

### Pillar 3 — Understandable (ASD-STE100 + Google + MDN prose)
- **Active voice:** Name the subject performing every action.
- **Sentence length:** Target **<= 20 words** in procedures and **<= 25 words** in explanations. Split multi-clause sentences.
- **One action per numbered step.**
- **Present tense and second person (`you`):** Avoid `will`, `should`, and `the user`.
- **Condition before action:** Always write `If X happens, do Y` (never `Do Y if X happens`).
- **One term per concept:** Build a mental glossary for the document and never rotate synonyms for the same component.
- **Expand acronyms on first use:** `Model Context Protocol (MCP)` -> `MCP`.
- **Inclusive & layout-independent wording:**
  - Use `allowlist`/`denylist`, `main`/`replica`, `coherence check`, `placeholder`.
  - Never use spatial words (`above`, `below`, `left`, `right`, `here`); name the exact section or artifact.
- **Remove filler & minimizers:** Cut `simply`, `just`, `easily`, `obviously`, `basically`, `it is important to note that`, `in order to` (use `to`).

### Pillar 4 — Usable (Formatting & verifiability)
- Format commands, code symbols, filenames, flags, and error names in `` `code font` ``.
- Format UI buttons, tabs, and menu labels in **bold**.
- Use straight quotes (`"`, `'`) and descriptive link text (never `click here`).
- Keep code examples minimal, realistic, and runnable with expected output when helpful.

---

## Step 3: Self-check gate (run before answering)

Verify every item before emitting your final response:
1. Does the first 1–2 sentences state the core answer or purpose (BLUF)?
2. Are all paragraphs <= 4 lines with zero walls of text?
3. Does every sentence average <= 20–25 words, use active voice, and place conditions before actions?
4. Is every technical component called by exactly one consistent term?
5. Are all filler words (`simply`, `just`, `obviously`), spatial words (`above`, `below`), and non-inclusive terms removed?
6. Are all code symbols in backticks, UI labels in bold, and technical facts 100% preserved?

---

## Output format by mode

- **Draft / Rewrite:** Output the clean final text directly. Add a brief **Changes & standards applied** bullet summary (<= 5 bullets) only when rewriting existing prose.
- **Audit:** Output:
  1. **Verdict (1–2 sentences):** Overall readability assessment across the 4 ISO 24495-1 pillars.
  2. **Findings table:** `Location | Rule violated | Issue | Suggested rewrite` (limit to high-impact findings).
  3. **Rewritten version:** Apply every fix cleanly so the user can copy or commit it immediately.
