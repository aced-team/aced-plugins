# Aced plugins

Aced's interview-prep plugin for Claude, ChatGPT and Codex. People install it from Claude's and
OpenAI's plugin directories, not from this repo. Each platform has its own self-contained folder:

```
claude/                             the plugin for Claude; Claude's plugin directory reads this folder
  .claude-plugin/                   manifest, with the MCP server inline, and the icon
  skills/                           the skills
  README.md                         what the plugin does and what data it sends
openai/                             the plugin for ChatGPT and Codex; zipped for OpenAI's directory
  .codex-plugin/                    manifest (with OpenAI's review test cases) and mcp.json
  assets/icon.png                   the icon
  skills/                           the skills
scripts/dev.sh                      runs Claude Code with claude/ against a local Aced server
```

## Keeping the two folders in sync

Nothing is shared or generated: `skills/` and the icon exist in both folders, and we keep them in
step by hand. When you change one, make the same change in the other, in the same pull request.

The icon is identical in both. The `prep` skill differs in one way: Claude's directory refuses
link syntax and the word "URL" in a skill, so the `claude/` copy describes links in words where
the `openai/` copy shows them, such as `[Title](url)`. To check, expect only those lines:

```
cmp claude/.claude-plugin/icon.png openai/assets/icon.png && echo icon in sync
diff -r claude/skills openai/skills
```

The plugin's name, description and MCP URL are in both manifests, so a change to one of those goes
in both too. Skills shouldn't name a specific assistant; when a step differs by platform they say
so inline, for example "If you're running in Claude Code, …".

Keep each folder to its own platform's files. Claude's directory scans everything in `claude/` and
refuses, from unverified organizations, scripts and files such as an MCP server list with sign-in
settings. That is why OpenAI's `mcp.json` lives only in `openai/`.

## Claude's plugin directory

The submission tracks `main` with the plugin path `claude`, so merging publishes a new version for
review.

## OpenAI's plugin directory

The listing at platform.openai.com/plugins is updated by uploading a ZIP of `openai/`, not from
`main`. Bump `version` in `openai/.codex-plugin/plugin.json`, then build from the repo root and
upload `dist/aced-openai.zip`:

```
mkdir -p dist && rm -f dist/aced-openai.zip
(cd openai && zip -qr -X ../dist/aced-openai.zip . -x '*.DS_Store')
```
