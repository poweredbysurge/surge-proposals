#!/bin/bash
set -e

# No proposal goes out without its deal sheet (the key facts Surge HQ reads). See adr/ADR-002.
node scripts/check-deal-sheets.mjs

OUT=".vercel/output"
STATIC="$OUT/static"

mkdir -p "$STATIC"

# Copy all static assets
cp -r index.html brand clients templates "$STATIC/"

# Write the required Vercel output config
cat > "$OUT/config.json" <<'EOF'
{
  "version": 3,
  "routes": [
    { "src": "/PDI", "dest": "/clients/PDI/index.html" },
    { "src": "/PDI/seo-report", "dest": "/clients/PDI/seo-report/index.html" },
    { "src": "/accuenviro", "dest": "/clients/accuenviro/index.html" },
    { "src": "/accuenviro/seo", "dest": "/clients/accuenviro/seo.html" },
    { "src": "/sunrise", "dest": "/clients/sunrise/index.html" },
    { "src": "/home-source", "dest": "/clients/home-source/index.html" },
    { "src": "/rc-all-exteriors", "dest": "/clients/rc-all-exteriors/index.html" },
    { "src": "/rc-all-exteriors/ads-plan", "dest": "/clients/rc-all-exteriors/ads-plan.html" },
    { "src": "/nonitos-roofing", "dest": "/clients/nonitos-roofing/index.html" },
    { "src": "/bath-fitter-san-diego", "dest": "/clients/bath-fitter-san-diego/index.html" },
    { "src": "/home-source/onboarding", "dest": "/clients/home-source/onboarding.html" },
    { "src": "/home-source/phase-2", "dest": "/clients/home-source/phase-2.html" },
    { "src": "/rush-delivery", "dest": "/clients/rush-delivery/index.html" },
    { "src": "/senor-tequilas", "dest": "/clients/senor-tequilas/index.html" },
    { "src": "/senor-tequilas/seo-report", "dest": "/clients/senor-tequilas/seo-report.html" },
    { "src": "/senor-tequilas/designs/support.js", "dest": "/clients/senor-tequilas/designs/support.js" },
    { "src": "/senor-tequilas/designs/([a-z]+)", "dest": "/clients/senor-tequilas/designs/$1.html" },
    { "src": "/test", "dest": "/clients/test/index.html" },
    { "handle": "filesystem" }
  ]
}
EOF

echo "Build complete."
ls "$STATIC"
