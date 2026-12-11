# Aced

Prep for interviews with [Aced](https://www.aced.io) inside Claude, ChatGPT and Codex. The
plugin connects to Aced's interview data: real questions that candidates reported, verified
interview experiences, expert-written company guides, and courses. Every answer links back to
its source on Aced, so you know you're practicing with real questions.

## What it does

| Skill | Use it when |
|---|---|
| `prep` | You have a job description. Paste it in, or paste the posting URL, and get a study plan for that company and role, built from Aced data with every source linked. |

## Install

**Claude Code:**

```
/plugin marketplace add aced-team/aced-plugins
/plugin install aced@aced-plugins
```

**claude.ai or Cowork:** go to **Customize > Plugins > Add > Add marketplace** and enter
`aced-team/aced-plugins`.

**Codex:**

```
codex plugin marketplace add aced-team/aced-plugins
```

Then install **Aced** from the plugin directory in the ChatGPT desktop app or Codex.

## Connecting

The plugin adds the Aced connector (`https://www.aced.io/api/mcp`). You can search and read
free content without signing in. Members-only lessons, guides and interview reports ask you
to sign in to Aced, and they unlock with an active Aced membership.

## Aced's own paid services in results

Study plans promote Aced's paid plan and services in these places:

- **Practice with a coach:** each plan recommends 1–2 Aced coaches and includes a mock
  interview with one of them. Coaching sessions are paid and booked on Aced.
- **🔒 items:** plans list members-only guides, lessons and reports, and offer to unlock
  them by signing in. If you're signed in without a membership, the plan links once to
  Aced's membership page.

Results contain no affiliate links and no promotion for other companies.

## Try it

> Here's the JD for a job I'm interviewing for: [paste]. Help me prep.
