# skills

My personal agent skills, kept in source control.

Each skill is a directory in `skills/` that contains a `SKILL.md`. `make install` symlinks every one of them into:

- `~/.claude/skills` (Claude Code)
- `~/.agents/skills` (other agents)

Because they're symlinks, editing a skill in this repo takes effect right away.

## Usage

```sh
make new NAME=my-skill   # scaffold skills/my-skill/SKILL.md
make install             # link all skills (idempotent; prunes links to deleted skills)
make list                # show install status
make uninstall           # remove only the links that point into this repo
```

Override the destinations with `make install TARGETS="~/.claude/skills"`.

`install` never overwrites an existing real directory with the same name. It skips that skill and prints a warning instead.
