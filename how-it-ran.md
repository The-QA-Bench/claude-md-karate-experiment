# How the 20 sessions ran

- **Date:** December 2026.
- **Agent:** Claude Code 2.1.358 with Claude Sonnet 5.6 (`claude-sonnet-5-6`) at medium effort, in auto permission mode. No command was blocked.
- **Sessions:** a script started each prompt as a new non-interactive process (`claude -p`) in its own fresh copy of the starter project. The session got the prompt text and nothing else.
- **The only difference:** in `run-rules`, `CLAUDE.rules.md` was copied into the project as `CLAUDE.md`. In `run-baseline` there was no `CLAUDE.md`.
- **Switched off for all 20:** auto memory, personal settings, plugins and connectors.
- **Order:** all ten sessions without the file finished before any session with the file did. Up to six ran at once, each in its own folder.
- **Java:** OpenJDK 27.
- **API:** the shared public Petstore server. No session was re-run because of a network error.
- **Set aside:** five trial sessions (prompt 1 twice, prompts 2 to 4 once) ran before these 20. A narrower permission list had blocked some of their commands, so they are not scored or included here.

## Limits

- This is a small demo, not a benchmark: ten prompts, one session each per run, one model, one project.
- The starter project's example test already uses `baseUrl` and a title in the rule 3 format. That probably helped the run without the file on rules 2 and 3.
- A score of 80 out of 80 is not a guarantee. Claude Code reads `CLAUDE.md` as context, not as enforced configuration ([docs](https://code.claude.com/docs/en/memory)).
