# Surge Proposals — Project Intelligence

## Who we are
Surge is a creative agency (and separately, a home services marketing agency).
This project handles CLIENT-FACING PROPOSALS only.

## Two proposal modes — always confirm before generating
- **Creative agency**: web design, branding, SEO, redesigns. Brand voice: premium, strategic, direct.
- **Home services marketing**: Meta Ads, PPC, AI automation, speed-to-lead. Brand voice: results-driven, urgent, ROI-focused.
Today's proposals are for: CREATIVE AGENCY unless instructed otherwise.

## Decisions (ADRs)

Meaningful decisions about how proposals are built here live in `adr/`.
Read `adr/README.md` before changing payment wiring, page structure, or deploy
conventions. When you make a decision worth remembering, write the ADR the same
day using `adr/adr-template.md`. ADRs are immutable once accepted: supersede,
don't edit.

## Brand tokens
- Background: #080808
- Accent: #dee535 (primary) / #b8be2a (hover)
- Text: #ffffff primary, #9ca3af secondary
- Fonts: "Bebas Neue" (display/headings), "Manrope" (body)
- Load from Google Fonts: Bebas Neue 400, Manrope 400/500/600
- Border radius: 8px standard, 16px cards

## Working template (since 2026-12-02)
New proposals start from `clients/bath-fitter-san-diego/index.html`. Sam made this light design the working
template for all new proposals on Dec 2, 2026 (see `adr/ADR-003-sign-inside-pay-and-start.md`). Copy that file,
then replace the client facts, the findings, the plan, the prices and the deal sheet. Where this section and the
older sections below disagree, this section wins.

- Light page, lime (#dee535) as a highlight behind dark text. Dark is kept for the header and the Investment section.
- Fonts: Archivo 900 (display), Manrope (body), IBM Plex Mono (labels). Same tokens as thesurgeagency.com.
- Fixed header: Surge wordmark, client name, document type, phone (619-257-6251), Pay and start. Progress tracker under it.
- Order: hero that leads with the outcome, how buyers search (pinned phone walkthrough), what we found, what waiting costs, the plan, first 90 days, investment, why Surge.
- Search visuals look like a real results page. No search engine logo. Sources for any outside number are linked on the page.
- No separate signature section. Signing happens inside the Pay and start sheet: options, name, title, one button.
  The sheet's form has `signer_name`, `signer_title`, `date` and one field per option, and its submit handler calls
  `window.surgeDealSigned(e.target)` before it opens Stripe.
- One Stripe Payment Link per priced option, in `STRIPE_LINKS` at the top of the script. Each carries the client slug.
- Each proposal also gets a few details that are specific to that client. Sam supplies those.
- Every proposal gets its own share card (the picture that shows when the link is pasted in Slack, a text or an email).
  Recipe, set by Sam on Dec 3, 2026: light card, Surge wordmark, client name, document type and month in the dark top bar,
  the page's own headline with the last lines in lime, three short tags, the dot grid. No price, no phone number, no findings.
  Build it from `templates/og-card.html` (the address to use is in the comment at the top of that file), screenshot it at
  1200 x 630, save it as `clients/[name]/og-v1.png`, and point `og:image` and `twitter:image` at the full address
  `https://proposals.thesurgeagency.com/clients/[name]/og-v1.png`. Copy the block of share tags from the Bath Fitter page.
  When a card changes, save it under a new number (og-v2.png), because apps keep the old picture for a link they have seen.
  `brand/SurgeProposalOG.png` is the old generic card. Do not use it on new proposals.
- Favicon: the green Surge bolt on black, `/brand/favicon.png` (the same file as the website's). Link it from this site, not from thesurgeagency.com. The old `https://thesurgeagency.com/favicon.ico` link on earlier proposals no longer exists.
- `templates/creative-agency.html` is the old dark layout. Keep it for the deal sheet block reference only.

## Proposal structure (creative agency)
Every proposal HTML file must include these sections in order:
1. Hero — client name, project title, prepared by Surge, date
2. The opportunity — 2-3 sentences on what we see for their business
3. Scope of work — itemized deliverables with descriptions
4. Timeline — visual phase breakdown
5. Investment — pricing table with options/tiers if applicable
6. Why Surge — 3 proof points, no fluff
7. Signature + next steps — typed name field, date, "Let's go" CTA → Stripe payment link

## Deal sheet: required on every proposal
Every `clients/[name]/index.html` ends with a hidden deal sheet: `<script type="application/json" id="surge-deal">`.
It holds the key facts Surge HQ needs to set the client up the moment they pay: who they are, the services sold
(keys from `scripts/deal-sheet.mjs`), the price and first payment, the website path, and what the client sells and where.

- Copy the block from `templates/creative-agency.html` and fill in every item. It must match the visible page exactly.
- `client.slug` is the folder name. The Stripe payment link must carry the same slug as `client_reference_id` or `metadata.client_slug`.
- The page loads `/brand/deal-sign.js`, and the signature handler calls `if (window.surgeDealSigned) window.surgeDealSigned(e.target);`. The signature form's fields are named `signer_name`, `signer_title` and `date`. That is what tells Surge HQ the deal was signed.
- Run `node scripts/check-deal-sheets.mjs [name]` before pushing. `build.sh` runs it, and the deploy stops if a sheet is missing or incomplete.
- If the price or scope on the page changes, change the deal sheet in the same edit.
- If the client picks something at signing that changes what they pay (website monthly or in full, for example), mark that option `"priced": true`, put only the part that is the same for every choice in `price`, and leave `first_payment` out. See `adr/ADR-004-priced-options-carry-the-first-payment.md`.
- Never add a new proposal to `scripts/deal-sheet-legacy.json`. That list is only for proposals sent before Nov 23, 2026.
- Why and how: `adr/ADR-002-deal-sheet-on-every-proposal.md`.

## Output rules
- Single self-contained HTML file. Tailwind CDN via jsDelivr. No build step.
- Mobile-first. Test at 390px width mentally before finalizing.
- Dark background (#080808) always. Accent (#dee535) for CTAs, highlights, active states.
- Scroll-driven sections. Smooth scroll. Subtle entrance animations (Intersection Observer).
- Signature section: name input + date input + submit button. On submit: POST to a Netlify function or mailto fallback until backend exists.
- Payment button: Stripe **Payment Link** (not a hosted invoice URL). Opens in new tab.
  See `adr/ADR-001-stripe-payment-links-for-proposals.md` for why, and for the narrow
  cases where a hosted invoice is still correct.
- DO NOT use placeholder lorem ipsum. Use real context from notes.md.

## File naming
clients/[kebab-case-client-name]/
  notes.md       ← discovery notes go here before generating
  index.html     ← generated output (must be index.html, not proposal.html)

## Deploy
Vercel. Each proposal gets a unique path: proposals.thesurgeagency.com/[client-name]
Run: vercel --prod from the surge-proposals root, NOT the client folder (api/ must be at root).

**Every new client requires two manual steps before pushing — skip either and the proposal will 404 or show broken images:**

1. **Add the route to `build.sh`** (not just `vercel.json`). The build script generates its own hardcoded Vercel output config at `.vercel/output/config.json` that overrides `vercel.json` at deploy time. Add the route inside the heredoc in `build.sh`:
   ```
   { "src": "/[client-name]", "dest": "/clients/[client-name]/index.html" },
   ```

2. **Use absolute image paths in `index.html`**. When Vercel serves `/clients/[client-name]/index.html` at the URL `/[client-name]`, relative paths like `img/foo.png` resolve to `/img/foo.png` (wrong). Always write image sources as `/clients/[client-name]/img/foo.png`.

Also add the route to `vercel.json` for consistency, but `build.sh` is what actually governs the live deploy.

## Environment variables (set in Vercel dashboard + .env locally)
- STRIPE_API_KEY — Stripe secret key (sk_live_...)
- RESEND_API_KEY — Resend API key for proposal approval emails
- HQ_SUPABASE_URL, HQ_SUPABASE_ANON_KEY, HQ_INTAKE_SECRET: let `/api/signed` report a signed deal to Surge HQ

## Proposal approval notifications
When a client signs the proposal, the form POSTs to /api/notify (api/notify.js).
This fires a formatted email to sam@thesurgeagency.com and mario@thesurgeagency.com.
Sent from: proposals@updates.thesurgeagency.com
No email is sent to the client — they only interact via the proposal page.
RESEND_API_KEY must be set in Vercel environment variables or emails will silently fail.

## Where the numbers come from (since 2026-12-07)
Every number on a proposal comes from Surge HQ's proposal data pull, never from Agency OS (retired, see
`adr/ADR-005-proposal-data-from-surge-hq.md`). HQ pulls Ahrefs (market table, traffic history, top pages,
funnel, demand), DataForSEO (live map pack and ranks in the prospect's city) and Local Falcon, and saves it
to the workspace vault at `clients/[name]/proposal-pull.md`. To run it, send the HQ bot:
`proposal pull [name] [domain] in [City, ST] services: [a, b]` (add `competitors: a.com, b.com`, `company: [name on Google]`, `scan`).
Use the pull's numbers as they are, write n/a where it says n/a, and never quote the prospect before a discovery call.

## How to generate a new proposal
1. Sam provides: client name, proposal type (creative/home services), any notes
2. Read clients/[name]/notes.md if it exists, and the HQ pull (above)
3. Ask for any missing critical info: budget range, timeline, key pain points
4. Copy the working template (`clients/bath-fitter-san-diego/index.html`) to `clients/[name]/index.html` and rewrite it for the client
5. Confirm scope and pricing with Sam before finalizing
6. Fill in the deal sheet at the bottom of the page and run `node scripts/check-deal-sheets.mjs [name]`
7. Output the file path and remind Sam to add the Stripe payment link (with the client slug on it)