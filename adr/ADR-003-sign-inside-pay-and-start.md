# ADR-003: Signing lives inside the Pay and start sheet, on the light proposal design

**Status:** Accepted
**Date:** 2026-12-02
**Decider:** Sam Delgado
**Implementation status:** In progress. Built in `clients/bath-fitter-san-diego/index.html`, not deployed.
**Scope:** All proposals

## Context

Proposals so far ended with a signature block (name, title, date, checkboxes) and then a separate payment step. Sam's feedback on Dec 2, 2026, while building the Bath Fitter San Diego proposal: the signing step is confusing, the page needs to be frictionless, and the client should be able to hit one "Pay and start" button from anywhere on the page.

ADR-002 still stands: every client approves a proposal before paying, and that approval is what sends the deal sheet to Surge HQ (`/brand/deal-sign.js` to `/api/signed`). HQ uses it when the first payment clears. Dropping the signature completely would mean HQ sets up a client without knowing what they bought.

On the same day Sam said the new light page design becomes the default for all new proposals.

## Decision

1. There is no separate signature section. Signing happens inside the Pay and start sheet: the client picks any options, types their name (title is optional) and presses one button. That one press records the approval, sends the deal to HQ, emails Sam and Mario, and then opens the Stripe Payment Link.
2. The light design in `clients/bath-fitter-san-diego/light.html` is the starting point for every new proposal: fixed header (Surge logo, client, document type, phone, Pay and start), progress tracker, floating Pay and start button, lime as the highlight on a light page, dark offer section.

The sheet keeps everything `scripts/check-deal-sheets.mjs` asks for: the `surge-deal` block, `/brand/deal-sign.js`, a call to `window.surgeDealSigned(e.target)`, fields named `signer_name`, `signer_title` and `date`, and one field for each declared option.

## Options considered

- **Name and pay on one press (chosen).** One sheet, one button. HQ gets the deal a moment before the client lands on Stripe, which is the order ADR-002 needs.
- **Pay first, sign after.** Sam raised this as a maybe. The client would pay on Stripe and then come back to a page to type their name. Not chosen for now: HQ starts setup when the payment clears, so it would start without the deal details, and some clients would pay and never come back to sign.
- **Pay only, no name.** The least friction, but nothing sends the deal sheet and there is no record of who approved the scope.
- **Keep the old signature section.** Works with HQ today, but it is the step Sam called confusing.

## Order confirmed

Sam first floated "maybe they pay first and then sign after". On Dec 2, 2026 he confirmed the name and the payment go on the same press, as built. He also confirmed the light page replaces the dark draft and is the working template for new proposals. Each proposal still gets a few client-specific details that he supplies.

## Consequences

- The client sees one step, not two.
- The deal sheet check passes without changes.
- When a proposal has a choice that changes the price (Bath Fitter: website monthly or paid in full), each choice needs its own Stripe Payment Link, and the choice reaches HQ as a signed field. The deal sheet price block still states one case, so HQ has to read the field to know which one was picked.
- `templates/` still holds the old signature layout. Until a clean template is cut, new proposals copy `clients/bath-fitter-san-diego/index.html` (see CLAUDE.md, "Working template").
- Older proposals keep their signature section. No need to rebuild them.

## Related ADRs

- Related: ADR-001 (Stripe Payment Links), ADR-002 (deal sheet on every proposal)

## References

- `clients/bath-fitter-san-diego/index.html` and `notes.md`
- Claude project doc `claude/POST-DISCOVERY-PROPOSAL-FLOW-BATH-FITTER-2026-12-02.md`
