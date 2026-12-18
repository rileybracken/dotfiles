# Issue tracker: Jira

Issues on this machine live in Jira. Matt Pocock's skills (`to-tickets`, `to-spec`, `triage`, `wayfinder`, `implement-spec` and the rest) and any other work with issues use Jira through the Atlassian MCP server's tools.

- If no Atlassian tools are available, say so. Don't fall back to GitHub Issues or local files.
- **Project:** use the Jira project that the repo's `CLAUDE.md` or `AGENTS.md`, or the Tracker slot of its workstream's home repo, names. Without one, ask me which project, once per session. In repos that aren't mine, record it nowhere in the repo.
- **Organization rules:** if an installed skill handles Jira tickets for the organization (its fields, templates and writing rules), use it to create and edit tickets. Its rules win over the shapes Matt Pocock's skills describe.
- **Triage labels:** the defaults (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`) are Jira labels. Ask before adding any label the project doesn't use yet.
- **Dependencies:** record ticket order with Jira's "blocks" / "is blocked by" issue links.
- **Parent and child:** a ticket split from an existing one gets that ticket (or its epic) as its parent.
- **Closing work:** move the ticket through its workflow with a transition. Read the available transitions first; never guess a status name.
