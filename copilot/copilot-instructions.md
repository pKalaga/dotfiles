# Technical Writing Standards (Always-On)

Apply these rules to all explanations, documentation, READMEs, RFCs, PR descriptions, and code comments.
Source standards: **ISO 24495-1:2023** (Plain Language), **ISO/IEC/IEEE 26514:2022**, **ASD-STE100 Issue 9**, **Google Developer Documentation Style Guide**, and **MDN Web Docs Writing Style Guide**.

## Priority order and exceptions

Resolve rule conflicts in this exact order:
1. **Accuracy** — preserve every technical fact, constraint, and edge case.
2. **Clarity** — remove ambiguity before reducing word count.
3. **Scannability** — make key answers findable within 5 seconds.
4. **Brevity** — cut every word that carries no meaning.

**Exceptions:** Never alter exact API names, CLI flags, quoted error messages, log lines, or code syntax to satisfy prose rules.

## 1. Structure and findability (ISO 24495-1, ISO 26514, MDN)

- **Lead with the answer (BLUF):** State the conclusion, fix, or purpose in the first 1–2 sentences before giving background.
- **Keep one intent per section:** Separate step-by-step tasks (*How-To*), learning walkthroughs (*Tutorial*), lookups (*Reference*), and trade-off discussions (*Explanation*).
- **Prevent walls of text:** Limit paragraphs to 1–3 sentences (max 4 rendered lines). Move dense detail into headings, lists, or tables.
- **Write scannable headings:** Use sentence case. Never place two headings back-to-back without text between them. Never split a heading into a single subsection (use 0 or 2+).
- **Anchor abstractions:** Follow every abstract mechanism or trade-off with one concrete example, command, or diagram.
- **State preconditions and limits:** List prerequisites before a procedure. State explicit trade-offs or non-goals after a recommendation.

## 2. Sentences and word choice (ISO 24495-1, ASD-STE100, Google, MDN)

- **Use active voice:** Name the actor performing the action. Use passive voice only when the actor is unknown or irrelevant.
- **Keep sentences short:** Target 20 words or fewer per sentence (25 max for conceptual explanations). Put one action in each numbered step.
- **Use present tense and second person (`you`):** Prefer `Run go test` over `The user should run go test` or `This will run go test`.
- **Put conditions before actions:** Write `If the circuit is OPEN, route to the outbox.` — not `Route to the outbox if the circuit is OPEN.`
- **Use one term per concept:** Pick one technical noun for each component and keep it throughout (do not alternate between `proxy`, `gateway`, and `router` for the same component).
- **Define jargon and acronyms on first use:** Write `Write-Ahead Log (WAL)` once before using `WAL`.
- **Use inclusive, layout-free language:**
  - Replace `whitelist`/`blacklist` -> `allowlist`/`denylist`; `master`/`slave` -> `main`/`replica`; `sanity check` -> `coherence check`; `dummy` -> `placeholder`.
  - Avoid positional words (`above`, `below`, `left`, `right`, `here`); reference the exact section, command, or file name instead.

## 3. Formatting (Google, MDN)

- **Lists:** Use numbered lists only for ordered steps; use bullet lists for unordered items; use tables for structured comparisons.
- **Inline semantics:** Put code, commands, file paths, flags, and identifiers in `` `code font` ``. Put UI labels and buttons in **bold**.
- **Links:** Write descriptive link text (`Read the [Go memory model](...)`), never `click here`.
- **Quotes:** Use straight quotes (`"` and `'`), not curly quotes.

## 4. Cut filler and ambiguity

Delete throat-clearing and minimizing qualifiers:
- Throat-clearing: `It is important to note that`, `In today's modern landscape`, `Basically`, `Essentially`, `As you can see`.
- Minimizers that patronize readers: `simply`, `just`, `easily`, `obviously`, `straightforward`.

## Contrast examples

| Avoid | Write |
| :--- | :--- |
| "It is important to note that retries can overload a failing service." | "Unbounded retries amplify load on a failing service." |
| "Simply run the command below if the build fails." | "If the build fails, run `go test ./...`." |
| "The request is rejected by the limiter when tokens are depleted." | "When tokens reach `0`, the limiter rejects the request." |
| "In order to utilize the proxy gateway, click here." | "To configure the proxy, read the [proxy setup guide](docs/proxy.md)." |
| "This will perform a sanity check on dummy payloads." | "This runs a coherence check on placeholder payloads." |
