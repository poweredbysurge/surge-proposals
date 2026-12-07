# ADR-005: Proposal data comes from Surge HQ, not Agency OS

- Status: Accepted
- Date: 2026-12-07
- Deciders: Mario (Agency OS cutover, workspace `decisions/ADR-0009-agency-os-cutover.md`)

## Context

Since Oct 30, 2026 a proposal's content (data pull, angles, forecast, deck) came from Blueprint's Agency OS, and
`scripts/agency-os-render.mjs` turned its deck into a Surge page. On Dec 7 Mario called the full Agency OS cutover.
The renderer also still produced the old dark layout, while every proposal since Dec 2 starts from the light
Bath Fitter San Diego page (ADR-003). Agency OS's pull had capped keyword and referring domain counts at 100 (Bath Fitter).

## Decision

- Surge HQ runs the proposal data pull with its own keys (Ahrefs, DataForSEO, Local Falcon): surge-hq
  `orchestrator/src/proposal-pull.ts`. Trigger: `proposal pull <slug> <domain> in <City, ST> services: <a, b>`
  to the HQ bot, or a proposal task whose brief carries `domain:`, `market:`, `services:` lines.
- The pull is saved in the workspace vault at `clients/<slug>/proposal-pull.md` (brief plus full JSON). The
  proposal page is written from it, starting from the working template.
- `scripts/agency-os-render.mjs` and the Agency OS draft for Bath Fitter corporate (`clients/bath-fitter/surge.json`)
  are removed.

## Consequences

- No proposal step needs Agency OS, its token or its approvals.
- Counts are account totals from Ahrefs batch analysis, not row counts, so the 100 cap is gone.
- The pull's findings rest on data only, its gaps are listed, and its forecast prints the assumptions next to it,
  so a pre-call draft cannot quote a call or guess a number.
