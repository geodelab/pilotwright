# Contributing

Thanks for helping make pilots faster and safer to build.

## Good first contributions
- Run pilotwright on the fictional example and open an issue with what broke, which agent and version you used, and where it went wrong.
- Add a lesson to `core/reference/lessons-learned.md`. Keep it generic: no customer names, account IDs or data.
- Improve a template in `core/templates/`.
- Add a pilot recipe (a worked design for a common pattern).

## Rules
- Never weaken a guardrail about AWS changes, credentials or data. Make it stricter if you like.
- Keep the core tool-neutral. Tool-specific files go in `adapters/`.
- Test scripts with `bash -n` and on a scratch folder before opening a pull request.
- By contributing, you agree your contribution is licensed under Apache-2.0.
