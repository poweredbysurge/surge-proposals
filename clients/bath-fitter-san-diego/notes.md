# Bath Fitter San Diego - proposal notes

Status: LIVE at proposals.thesurgeagency.com/bath-fitter-san-diego since 2026-12-03. "Draft" came off the header on Dec 3 (Sam). Stripe links connected. Not sent to the client yet.

- Contact: Melissa Ouellette (mouellette@bathfitter.com). Owner and decision maker: Justin.
- Discovery call: 2026-12-02. Meeting with Melissa planned for Fri 2026-12-04.
- Packages (website pricing): Local SEO + AEO $3,500/mo, AI Authority $3,000/mo, Custom Website $1,000/mo for 12 months or $9,600 paid in full.
- Page does not name their current agency. Coachella Valley follows once San Diego works. Paid ads are mentioned as optional.
- Full record, facts and sources: Claude project doc `claude/POST-DISCOVERY-PROPOSAL-FLOW-BATH-FITTER-2026-12-02.md`.
- `clients/bath-fitter/` is the older pre-call Agency OS draft about corporate. This folder replaces it.

Before it goes out:
- Replace the five screenshot slots (class `shot`) with real images under `/clients/bath-fitter-san-diego/img/`.
- Sam's styling updates.
- Add the Stripe Payment Link (STRIPE_LINK, with client_reference_id=bath-fitter-san-diego).
- Confirm the deal sheet price fields (draft assumes website on monthly payments: $7,500/mo, first payment $7,500).
- Change "Draft" back to "Confidential" in the nav.
- Add the route to build.sh and vercel.json.

## Version 2, light direction (2026-12-02, late)

File: `light.html`, beside `index.html` (draft 1, dark). Sam's direction after draft 1: light page with lime as a highlighter, fixed header (logo, client, document type, phone), progress tracker, floating Pay and start, no signature step, a search walkthrough with tooltips, scroll animations, hero that leads with the outcome.

Before `light.html` can replace `index.html`:
- Pay-only has no signature form, so `scripts/check-deal-sheets.mjs` would fail it (it requires `signer_name`, `/brand/deal-sign.js` and `surgeDealSigned(`). Sam and Mario need to decide how HQ learns a deal started, and update ADR-002 and the check.
- Two Stripe Payment Links (website monthly, website in full) go in `STRIPE_LINKS` at the top of the file.
- Confirm what is due at start ($7,500 or $16,100 is an assumption).
- Replace the illustrated search panels, the map dot grids and the three screenshot slots with real captures.
- Remove "Draft" from the header label.

## Version 6, sign inside Pay and start (2026-12-02)

Sam's call: keep signing, but inside the Pay and start sheet. See `adr/ADR-003-sign-inside-pay-and-start.md`.

- `light.html` now has the deal sheet, loads `/brand/deal-sign.js`, and the Pay and start sheet is a form: website option, name, title (optional), hidden date. One press sends `/api/notify`, calls `surgeDealSigned`, then goes to the Stripe link for the option picked. With no link set it shows a "You are in" message.
- The first bullet in the Version 2 list above is closed. `light.html` passes the same checks as `check-deal-sheets.mjs` (tested directly, since the script only reads `index.html`).
- Also on the page since v5: a "what waiting costs" block using public bath remodel prices ($8,700 to $13,400) until Melissa sends their average job value.

Still open before `light.html` replaces `index.html`:
- Sam to confirm name-and-pay on one press versus pay first, sign after.
- Two Stripe Payment Links in `STRIPE_LINKS` (each with client_reference_id=bath-fitter-san-diego).
- Deal sheet price assumes website on monthly ($7,500/mo, $7,500 due). Paid in full is $16,100 due. HQ has to read the signed `website_payment` field to know which.
- Real captures in place of the illustrated search panels, map dots and three screenshot slots.
- Swap the placeholder job value range for Melissa's number.
- Remove "Draft" from the header, add routes to build.sh and vercel.json.

## Light version is now index.html (2026-12-02, late)

Sam confirmed: name and pay on the same press, the light page replaces the dark draft, and this page is the working template for new proposals (CLAUDE.md, "Working template").

- `light.html` was renamed to `index.html`. `node scripts/check-deal-sheets.mjs bath-fitter-san-diego` passes.
- The dark draft 1 was moved out of the repo to `Surge-Cowork/_local/bath-fitter-san-diego-draft-1-dark.html` so it does not deploy.
- Stripe: Sam asked for the Stripe setup. Plan is two Payment Links (ADR-001), not invoices, so nothing is billed before they agree: (1) $6,500/mo services + $1,000/mo website, $7,500 due at start, (2) $6,500/mo services + $9,600 website once, $16,100 due at start. Blocked on Sam signing the Stripe connector back in.
- The website at $1,000/mo has to stop after 12 payments. A Payment Link will not end it, so that line needs to be removed from the subscription after payment 12.
- Sam has a few more client-specific items to add and cite on the page. Waiting on those.

## Version 7: real Google captures and Stripe (2026-12-02, 11:30pm)

- New block "On Google, December 2" in What we found: six cards built from Sam's captures (map, AI Overview, AI comparison, the two ads, two Bath Fitter ads on the brand name, where the click lands). Images are in `img/`. The three screenshot slots are gone.
- Sources for the ad page comparison, read Dec 2: micro.bathfittersd.com/bath-remodel, bathfitter-baths.com (national agent page), bathroomremodel.shugarmansbath.com/san-diego. Offers change. Recheck them the day this goes out.
- Financing finding now says four terms (12, 24, 48, 72 months).
- Stripe (Surge live account): two Payment Links, per ADR-001. No customer and no invoice were created.
  - Website monthly: plink_1UiUQqCsRrvmli7rkBGc5v6a, https://buy.stripe.com/00w7sK33R88J7US2242ZO03 ($6,500/mo + $1,000/mo, $7,500 due at start)
  - Website in full: plink_1UiUQqCsRrvmli7rLZsmendb, https://buy.stripe.com/8x24gy9sfcoZejg0Y02ZO04 ($6,500/mo + $9,600 once, $16,100 due at start)
  - Prices: SEO + AEO price_1UiUQSCsRrvmli7rbtkZIbCF, AI Authority price_1UiUQaCsRrvmli7rYlLrygNh, website monthly price_1UiUQaCsRrvmli7r89cwH48s, website in full price_1UiUQbCsRrvmli7rA39UJYiw.
  - If they pick monthly: take the website line off the subscription after payment 12. The link will not end it.
  - Not yet logged in `workspace/operations/stripe-billing.md`.

Still open before it goes out:
- Sam to confirm which search the Shugarman's ad and the AI Overview came from, and that the comparison answer is from Google's AI.
- Map dot grids are still illustrations (Mario's Local Falcon scans replace them). The phone walkthrough is still drawn, not captured.
- Melissa's average job value replaces the placeholder range.
- Remove "Draft" from the header, add routes to build.sh and vercel.json, commit and push.

## Published for review, and the share card (2026-12-03)

- Published 2026-12-03 through PR #5. Mario has the link in #leads for review.
- Pay and start is live on the published page. Do not submit the sheet while reviewing.
- Share card: `og-v1.png`, light, built from `templates/og-card.html`. Recipe for all new proposals is in CLAUDE.md under "Working template".

## Mario's review, folded in (2026-12-03)

Source: Mario's reply in #leads, https://poweredbysurge.slack.com/archives/C0ARAC3LGTW/p1796287089432299

Done on the page:
- The two drawn map grids are now the real Local Falcon scans (tub to shower conversion, 9x9, 10 miles, Dec 2). El Cajon: report ce8b6f550f8bf91, Bath Fitter #1 with 54.3%. Morena Blvd: report 1a259647c6891ec, Bath Fitter #15 with 3.7%, Shugarman's #4 with 28.4%. The Morena image shows Shugarman's rank at each point, not Bath Fitter's, and the page says so.
- "Shugarman's holds the top five on every search we ran" now reads "Around their showroom, Shugarman's holds the top five on every search." In the El Cajon grid they are #26 to #77.
- Scoreboard: the AI row is now "Times AI answers link to your site", 19 vs 465 across all AI tools tracked (Copilot and Grok included). On ChatGPT, Google AI, Perplexity and Gemini it is 0 vs 183. Articles: 316 is now "300+" (their Learning Center count includes videos).
- "Local press nobody sees" is now "Local sponsorships nobody sees". These are sponsor logos, not press. Links: CBS 8 Working Fur Kids Giveathon (live per Ahrefs Nov 28, could not be opened from here), City of Santee Holiday Lighting (live, logo links to bathfittersd.com), Summer Movies in the Park (live, logo links to the ad page micro.bathfittersd.com/bath-remodel with ppc tracking). ArtWalk is gone and was dropped.
- Words that ran together when the page is read as text (headline, scoreboard labels) now have spaces.

Not changed, needs a decision:
- Deal sheet on pay in full. HQ reads the signed `website_payment` field, but the price lines come from the fixed sheet ($7,500/mo, first payment $7,500), so a pay in full signing would post those next to "Website payment: $9,600 paid in full". Stripe would charge $16,100, then $6,500/mo. Mario's fix is price.monthly 6500 with no first_payment. The check script requires first_payment, so that needs a change to `scripts/deal-sheet.mjs` and an ADR, or a first_payment of 6500 that means "services only".
- Nothing ends the $1,000/mo website line. Mario's suggestion: right after a monthly checkout, put a Stripe subscription schedule on it (12 cycles with the website item, then without). At minimum an HQ card due at month 12.

Waiting on:
- Melissa: Mario has a Gmail draft ready (job value, who covers what, Friday time).

## Deal sheet fix and the redrawn map (2026-12-03, later)

- Deal sheet: Sam chose to change the check. The website payment option is now marked `"priced": true`, `price.monthly` is 6500 (the two services) and there is no `first_payment` line. See `adr/ADR-004-priced-options-carry-the-first-payment.md`. HQ already skips the first payment line when it is missing (surge-hq `signed-deal.ts`).
- Map: Sam felt the Local Falcon export did not show what area each scan really covers. The two exports were lined up by their coastlines (the Morena scan center sits 335 px west and 48 px south of the El Cajon one, at 25.05 px per mile) and redrawn as one map to scale: `img/scan-map-base.webp` is the land and water, the dots, outlines, showrooms, place names and 5 mile scale bar are drawn in the page. Ranks were read off the two exports and match Mario's shares (44 of 81 and 23 of 81 in the top three).
- The raw exports are not in the repo. Reports: ce8b6f550f8bf91 (El Cajon) and 1a259647c6891ec (Morena Blvd) in Local Falcon.
- Still open: ending the $1,000 website line after 12 payments (Stripe subscription schedule at signing).

## Draft removed (2026-12-03)

- Sam: remove Draft, keep the placeholder job value for now, make sure it is sourced. The cost block now shows its source right under the number and says the range is another Bath Fitter franchise's published pricing (Bath Fitter Fam, Mullikin Group), not San Diego's books. Rechecked the source page on Dec 3: $8,723 to $13,445 across 2,310 shower installs, pricing verified November 17, 2026.
- Swap in Melissa's real average when it arrives and redo the three derived figures.

## Melissa's numbers on the page (2026-12-07)

- Melissa replied on Dec 7 with the average job value, the close rate and the 2026 lead source report from Lead Perfection. Her answers and the report are kept out of this folder on purpose, because everything under `clients/` is published with the site. They are in the Claude project doc and in the workspace at `clients/bath-fitter-san-diego/`.
- What waiting costs now uses her job value in place of the published range, and the three figures under it were redone. The "Estimate" tag and the outside source are gone.
- New block at the end of What we found: "9,156 leads this year. 78 from Google." It charts her lead report by type of source (leads, and the share that became an appointment). Vendors are grouped and not named.
- First 90 days: owner access to the Google profile, site and domain is the first step, and each of the four measures shows where it starts today.
- Deal sheet unchanged. `node scripts/check-deal-sheets.mjs bath-fitter-san-diego` passes.
