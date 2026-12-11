# Aced plugins

Aced's interview-prep plugin for Claude, ChatGPT and Codex. One plugin folder serves every
platform, and both marketplaces install it straight from `main`, so merging publishes.

```
.claude-plugin/marketplace.json     Claude marketplace
.agents/plugins/marketplace.json    ChatGPT/Codex marketplace
plugin/                             the plugin
  .claude-plugin/                   Claude only: manifest, with the MCP server inline, and the
                                    icon both manifests name (Claude's directory wants it here)
  .codex-plugin/                    ChatGPT/Codex only: manifest and mcp.json
  skills/                           shared: every platform loads these
openai/mcp.json                     MCP sign-in settings for OpenAI's plugin directory
```

Anything only one platform should read goes in that platform's dot-folder, and its manifest
points to it. Don't add files with names a platform loads automatically, such as `.mcp.json`,
`hooks/hooks.json`, `agents/` or `commands/`, at the top of `plugin/`: every platform that knows
the name would load them.

Each platform reads only its own manifest, so a change to the plugin's name, description or MCP
URL goes in both. Skills are shared: they shouldn't name a specific assistant, and when a step
differs by platform they say so inline, for example "If you're running in Claude Code, …".

## OpenAI's plugin directory

The listing at platform.openai.com/plugins is updated by uploading a ZIP, not from `main`. The ZIP
is `plugin/` without Claude's manifest, with `openai/mcp.json` in place of the plain one. Build it
from the repo root and upload `dist/aced-openai.zip`:

```
rm -rf dist && mkdir dist && cp -R plugin dist/openai
rm dist/openai/.claude-plugin/plugin.json
cp openai/mcp.json dist/openai/.codex-plugin/mcp.json
(cd dist/openai && zip -qr -X ../aced-openai.zip . -x '*.DS_Store')
```

`openai/mcp.json` carries the OAuth settings OpenAI asks for. It stays outside `plugin/` because
Claude's directory refuses an MCP server list with sign-in settings from unverified organizations.
The review test cases and release notes live in `plugin/.codex-plugin/plugin.json`. Bump `version`
there before uploading an update.
