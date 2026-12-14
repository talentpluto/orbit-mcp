# Orbit MCP

Polaris is Orbit's people-finding assistant. This
repository is the plugin marketplace that connects Claude Code and Codex to
it. It is separate from the Pluto recruiting plugin
([talentpluto/pluto-mcp](https://github.com/talentpluto/pluto-mcp)):
installing one never installs the other, and each has its own sign-in.

With Polaris you work on your own Polaris thread, the same one you text:
catch up on what Polaris found, say yes or no to people with your reasons,
refine searches, manage goals, answer intro requests and ask for intros.
Saved decisions are shared with the dashboard and Polaris. Searching here
does not automatically text results or change which person an SMS number
refers to.

Sign in with the phone you text Polaris from. New to Polaris? The sign-in
window lets you join: it finds your profile, then you text Polaris a short
code from your phone to start, the same way the website does. Polaris is open
to the same people as the website.

From Claude or Codex you can also tell Polaris about yourself (your agent
shows you what it will share first), see what Polaris remembers, answer intro
requests, update your profile and public page, import your LinkedIn
connections, send an email you approve from your own Gmail, and read your conversation with Polaris.

## Install

### Claude Code

```text
/plugin marketplace add talentpluto/orbit-mcp
/plugin install polaris@orbit
```

Then run `/mcp`, select **polaris**, and sign in. Start a new session
afterward.

New tools and behavior arrive from the server on their own. To keep the
plugin itself current, turn on auto-update for the marketplace (`/plugin`,
**Marketplaces**, select **orbit**), or update by hand with
`claude plugin update polaris@orbit`.

### Codex CLI

```bash
codex plugin marketplace add talentpluto/orbit-mcp
codex plugin add polaris@orbit
codex mcp login polaris
```

To refresh the marketplace later: `codex plugin marketplace upgrade orbit`.

### Codex desktop

Open **Plugins**, add the marketplace `talentpluto/orbit-mcp`, install
**Polaris** and sign in.

### Claude app

Add a custom connector with the URL
`https://app.talentpluto.com/api/mcp/orbit` and sign in. On Team and
Enterprise plans an admin may need to add the connector for you first.

## Try it

"What's new from Polaris?", "Pass on the first three, too senior", "Keep
looking for this every week", or "Tell Polaris about me".
