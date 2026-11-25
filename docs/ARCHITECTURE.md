# Library Architecture

## Design goals

- One focused responsibility per skill.
- Progressive disclosure through concise YAML metadata and detailed `SKILL.md` instructions.
- Version-aware guidance: inspect actual runtimes, frameworks, drivers, and database engines before implementation.
- Safe-by-default behavior for production, customer data, destructive commands, and schema changes.
- Portable authoring: skills are directory bundles using the open Agent Skills structure.

## Skill bundle format

Every skill is stored as:

```text
skills/<skill-name>/
└── SKILL.md
```

The `SKILL.md` starts with YAML frontmatter containing `name` and `description`. The name must match the containing folder.

Optional future resources may be added inside a skill folder, for example:

```text
skills/<skill-name>/
├── SKILL.md
├── references/
├── examples/
└── scripts/
```

Keep helper scripts narrow, documented, and safe to execute. Tell the agent to inspect a script's `--help` output before using it when applicable.

## Installation scopes

- Global: `%USERPROFILE%\.gemini\config\skills\<skill-name>\SKILL.md`
- Workspace: `<workspace>\.agents\skills\<skill-name>\SKILL.md`

The PowerShell installer copies only the folders under this repository's `skills/` directory. It never modifies project source code.

## Validation

`scripts/validate-skills.py` checks folder naming, required frontmatter fields, name/folder consistency, descriptions, and minimum content. GitHub Actions runs it on pushes and pull requests.
