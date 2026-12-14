# Maintaining Orbit MCP

The customer-facing setup lives in [README.md](README.md). This file covers
packaging and authentication for maintainers.

## Packaging

- Codex reads `.agents/plugins/marketplace.json`,
  `plugins/polaris/.codex-plugin/plugin.json` and `plugins/polaris/.mcp.json`.
- Claude Code reads `.claude-plugin/marketplace.json` and
  `plugins/polaris/.claude-plugin/plugin.json`. Its inline MCP config uses the
  same OAuth scopes and intentionally omits the Codex-only OAuth
  compatibility header.
- The skill in `plugins/polaris/skills` is shared by both clients.

Keep the two plugin manifests' name, version and server URL in sync, and bump
the version in both whenever the skill or manifests change: a set version is
how Claude Code detects an update, so a change without a bump reaches nobody.
(Claude Code would follow commits if the version were left out; Codex's docs
do not say what it does without one, so both keep it.)

## Guidance lives on the server

How an agent should work with Polaris (which tools, how to search, how to
show people, what needs the member's say-so) is said once, by the server: its
instructions (`lib/mcp/orbit/instructions.ts` in the webapp) and each tool's
description. Every host gets those at connect time and they change at every
deploy. The skill here is a copy on each member's machine that changes only
when their client updates the plugin, which for a third-party marketplace is
off by default. So the skill says only when to use Polaris and that the
connector is the contract; it names no tools, parameters or steps.

To change what agents do, change the server. Do not add guidance to
`SKILL.md`. `scripts/check-skill.sh` (run by the **Check skill** workflow on
every pull request) fails if the skill names a tool or parameter or grows
past its line budget.

## Server

`polaris` is the Orbit MCP at `https://app.talentpluto.com/api/mcp/orbit`
(`app/api/mcp/orbit` and `lib/mcp/orbit` in the webapp). It has its own OAuth
resource and the scopes `orbit:read`, `orbit:write`, `orbit:intro` and
`offline_access`, which the server never combines with recruiting or
personal-profile scopes. It is open to everyone on the Orbit allow list.

Sign-in uses the phone number the member texts Polaris from. The OAuth start
page sends any request with Orbit scopes to `/connect/polaris`.

## Repository ownership and rollout

This repository owns the Polaris connector packaging only. The shared MCP
server, its guidance for agents, authentication, search and background
workers remain in `talentpluto/webapp`; do not copy them into this plugin.
