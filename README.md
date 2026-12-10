# Aced plugins

Aced's interview-prep plugin for Claude, ChatGPT and Codex. One plugin folder serves every
platform, and both marketplaces install it straight from `main`, so merging publishes.

```
.claude-plugin/marketplace.json     Claude marketplace
.agents/plugins/marketplace.json    ChatGPT/Codex marketplace
plugin/                             the plugin
  .claude-plugin/                   Claude only: manifest, with the MCP server inline
  .codex-plugin/                    ChatGPT/Codex only: manifest and mcp.json
  skills/                           shared: every platform loads these
assets/icon.png                     listing icon for OpenAI's plugin directory
scripts/build-openai.sh             builds the ZIP to upload to OpenAI's plugin directory
```

Anything only one platform should read goes in that platform's dot-folder, and its manifest
points to it. Don't add files with names a platform loads automatically, such as `.mcp.json`,
`hooks/hooks.json`, `agents/` or `commands/`, at the top of `plugin/`: every platform that knows
the name would load them.

Each platform reads only its own manifest, so a change to the plugin's name, description or MCP
URL goes in both. Skills are shared: they shouldn't name a specific assistant, and when a step
differs by platform they say so inline, for example "If you're running in Claude Code, …".

## OpenAI's plugin directory

The listing at platform.openai.com/plugins is updated by uploading a ZIP, not from `main`. Run
`scripts/build-openai.sh` and upload `dist/aced-openai.zip`. The ZIP is `plugin/` plus the icon;
the review test cases, release notes and MCP sign-in settings OpenAI asks for live in
`plugin/.codex-plugin/`. Bump `version` there before uploading an update.
