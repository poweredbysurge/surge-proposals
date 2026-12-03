# ADR-004: A priced option can stand in for the first payment line

**Status:** Accepted
**Date:** 2026-12-03
**Decider:** Sam Delgado
**Implementation status:** Wired. Check, tests and the Bath Fitter San Diego deal sheet are updated.
**Scope:** All proposals

## Context

ADR-002 made every deal sheet state one price and one first payment. ADR-003 moved signing into the Pay and start sheet, where the client can also pick an option that changes what they pay. On the Bath Fitter San Diego proposal the client picks the website at $1,000 a month for 12 months or $9,600 in full.

The deal sheet could only state one of those. It said $7,500 a month with a $7,500 first payment. Mario checked what Surge HQ would post on a pay in full signing: "$7,500/mo, first payment $7,500" right above "Website payment: $9,600 paid in full", while Stripe charges $16,100 and then $6,500 a month. HQ already reads the option the client picked. The fixed price lines were the part that was wrong.

## Decision

An option in the deal sheet can be marked `"priced": true`. That means the choice changes what the client pays.

When a sheet has a priced option:

- `price` states only what is the same for every choice.
- `first_payment` may be left out. If it is there, it still has to be valid.
- The option the client picks, sent with the signature, carries the rest.

A sheet with no priced option still needs `first_payment`, as before.

The summary line reads "First payment: depends on the website payment chosen at signing. The price above is before that choice". HQ already skips the first payment line when it is missing.

## Options considered

- **Priced options, first payment optional (chosen).** One small rule. The HQ post reads right for every choice. Sam picked this on Dec 3, 2026.
- **Keep first_payment and set it to the services only amount.** No rule change, but the line would understate what the client pays on day one for every choice.
- **Put an amount on each option value** so the check and HQ can add it up. More exact, but it needs a new format, HQ changes and form values that match exactly. Worth doing if priced options become common.
- **Leave it.** The contradiction only shows on one of the two choices, but it would land in the client note and the #hq post on the day a client pays.

## Consequences

- HQ learns the real first payment from Stripe, not from the sheet, when a priced option is used.
- The page still has to state each choice and its price where the client can see it, and each choice needs its own Stripe Payment Link (ADR-003).
- Anything that reads `first_payment` has to handle it being absent. `scripts/deal-sheet.mjs` and surge-hq `signed-deal.ts` both do.
- Does not solve ending a fixed-length line, such as the 12 website payments. That is handled in Stripe at signing.

## Related ADRs

- Changes one rule in ADR-002 (first payment always required). The rest of ADR-002 stands.
- Related: ADR-001, ADR-003

## References

- `scripts/deal-sheet.mjs`, `scripts/deal-sheet.test.mjs`
- `clients/bath-fitter-san-diego/index.html`
- Mario's review in #leads, Dec 3, 2026
