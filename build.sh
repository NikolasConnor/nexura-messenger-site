#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

if ! command -v cargo >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
  source "$HOME/.cargo/env"
fi
export PATH="$HOME/.cargo/bin:$PATH"

rustup target add wasm32-unknown-unknown
if ! command -v wasm-pack >/dev/null 2>&1; then
  cargo install wasm-pack --locked
fi

rm -rf source dist
git clone --depth 1 --branch release/public-apk-site https://github.com/NikolasConnor/nexura-messenger.git source

mkdir -p dist
cp index.html privacy.html favicon.svg robots.txt sitemap.xml googlebe1114ed5c175945.html dist/\ncp -R testers dist/testers

sed -i 's/=1.0.229/=1.0.230/g' source/crypto-core/Cargo.toml source/crypto-wasm/Cargo.toml
wasm-pack build source/crypto-wasm --target web --out-dir ../web/src/crypto/pkg

cd source/web
npm install --no-audit --no-fund --onnxruntime-node-install-cuda=skip
npm run build -- --base=/app/ --outDir=../../dist/app
cd "$ROOT"

test -s dist/index.html
test -s dist/app/index.html
echo "Nexura site and web app build completed."
