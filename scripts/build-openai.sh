#!/usr/bin/env bash
# Build the package that gets uploaded at https://platform.openai.com/plugins.
#
#   scripts/build-openai.sh        writes dist/aced-openai-<version>.zip and dist/marketplace/
#
# OpenAI's directory wants a plugin.json and mcp.json at the package root, bundled icons and
# review test cases. plugin/ can't hold those: Claude would load a root mcp.json too. So the
# package is generated: name, version, description, listing text and the MCP URL come from
# plugin/.codex-plugin/, and openai/submission.json adds only what the directory alone needs
# (icons, MCP auth, review test cases, release notes).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

cp -R "$root/openai/assets" "$stage/assets"
cp -R "$root/plugin/skills" "$stage/skills"
find "$stage" -name .DS_Store -delete

version="$(node - "$root" "$stage" <<'JS'
const fs = require('fs');
const [root, stage] = process.argv.slice(2);
const load = (path) => JSON.parse(fs.readFileSync(`${root}/${path}`, 'utf8'));
const codex = load('plugin/.codex-plugin/plugin.json');
const servers = load('plugin/.codex-plugin/mcp.json').mcpServers;
const submission = load('openai/submission.json');

const shared = ['name', 'version', 'description', 'author', 'homepage', 'repository', 'license', 'keywords'];
const plugin = {
  $schema: 'https://agent-plugins.org/schemas/1.0.0/plugin.schema.json',
  ...Object.fromEntries(shared.filter((key) => key in codex).map((key) => [key, codex[key]])),
  extensions: {
    'com.openai': {
      interface: {...codex.interface, ...submission.interface},
      review: submission.review,
      publication: submission.publication,
    },
  },
};

const mcp = {
  $schema: 'https://agent-plugins.org/schemas/1.0.0/mcp.schema.json',
  mcpServers: Object.fromEntries(Object.entries(servers).map(([name, server]) => [name, {
    type: 'streamable-http',
    url: server.url,
    extensions: {'com.openai': {auth: submission.auth}},
  }])),
};

fs.writeFileSync(`${stage}/plugin.json`, `${JSON.stringify(plugin, null, 2)}\n`);
fs.writeFileSync(`${stage}/mcp.json`, `${JSON.stringify(mcp, null, 2)}\n`);
console.log(codex.version);
JS
)"

mkdir -p "$root/dist"
out="$root/dist/aced-openai-$version.zip"
rm -f "$out"
(cd "$stage" && zip -qr -X "$out" .)
echo "$out"
unzip -l "$out"

# The same package as a local marketplace, for testing in the ChatGPT desktop app before review:
#   codex plugin marketplace add ./dist/marketplace
market="$root/dist/marketplace"
rm -rf "$market"
mkdir -p "$market/.agents/plugins" "$market/plugins"
cp -R "$stage" "$market/plugins/aced"
cat > "$market/.agents/plugins/marketplace.json" <<'JSON'
{
  "name": "aced-local",
  "interface": {"displayName": "Aced (local)"},
  "plugins": [
    {
      "name": "aced",
      "source": {"source": "local", "path": "./plugins/aced"},
      "policy": {"installation": "AVAILABLE", "authentication": "ON_INSTALL"},
      "category": "Education & Research"
    }
  ]
}
JSON
echo "$market"
