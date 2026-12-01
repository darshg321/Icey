#!/usr/bin/env bash
# Build locally (the site imports ../firmware, which Vercel can't see) and
# upload dist/ as a prebuilt static deployment to the icey-learn project.
set -euo pipefail
cd "$(dirname "$0")/.."
npm run build
rm -rf .vercel/output
mkdir -p .vercel/output
cp -r dist .vercel/output/static
echo '{"version":3}' > .vercel/output/config.json
npx -y vercel@latest deploy --prebuilt --prod --yes
