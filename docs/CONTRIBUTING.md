# Contributing

Thanks for helping improve this engineering skills library.

## Before opening an issue

- Search existing issues and discussions.
- Describe the scenario, expected agent behavior, and current failure mode.
- Include framework/runtime/database versions when relevant.
- Remove secrets, credentials, personal data, and proprietary source code from examples.

## Adding or changing a skill

1. Keep each skill focused on one engineering responsibility.
2. Use a lowercase kebab-case folder name under `skills/`.
3. Add `SKILL.md` with YAML frontmatter at the beginning:

   ```yaml
   ---
   name: your-skill-name
   description: Explains what the skill does and when the agent should use it.
   ---
   ```

4. Ensure `name` matches the folder name.
5. Prefer evidence-based instructions over generic slogans.
6. Require version/schema/configuration inspection when behavior depends on them.
7. Include safety boundaries for production or destructive operations.
8. Do not tell the agent to invent APIs, schema, test output, or benchmark results.
9. Add references/examples/scripts only when they materially improve the skill.
10. Run validation:

    ```powershell
    python .\scripts\validate-skills.py
    ```

## Pull request checklist

- [ ] The skill has valid frontmatter.
- [ ] Folder and metadata names match.
- [ ] Instructions are specific, actionable, and non-contradictory.
- [ ] Version-specific assumptions are identified.
- [ ] Destructive and production actions require approval.
- [ ] No secrets or proprietary user data are included.
- [ ] Local validation passes.
- [ ] README/catalog and changelog are updated when needed.

## Style

Use clear, direct English in skill instructions. Explain what to inspect, what to do, what to avoid, and how to verify. Avoid claiming that a skill guarantees correctness or eliminates hallucinations.
