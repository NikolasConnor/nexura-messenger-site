# Cloudflare Workers deployment

This repository is configured for the Worker name `nexura`. With the Cloudflare account's workers.dev subdomain set to `nexura-messenger`, the public URL is:

`https://nexura.nexura-messenger.workers.dev/`

## Connect once in Cloudflare

1. Open Cloudflare Dashboard → **Workers & Pages** → **Create** → **Workers** → **Connect to Git**.
2. Connect GitHub and select `NikolasConnor/nexura-messenger-site`, branch `main`.
3. Set the build command to `bash build.sh`.
4. Set the deploy command to `npx wrangler@4 deploy`.
5. Set the root directory to `/` (repository root), keep the generated `wrangler.jsonc` configuration, and enable the `workers.dev` route.
6. Deploy. Subsequent pushes to `main` will build and deploy through Cloudflare.

The build script checks out the public application source from `NikolasConnor/nexura-messenger` on branch `release/public-apk-site`, builds its Rust/WASM crypto module and Vite web app, and places the site and app in the Worker assets directory.

**Important:** Cloudflare must be connected to the GitHub repository from the Cloudflare account that owns the `nexura-messenger.workers.dev` subdomain. GitHub Pages cannot publish to that hostname. No Cloudflare API token needs to be added to GitHub Secrets when using Cloudflare Workers Builds.
