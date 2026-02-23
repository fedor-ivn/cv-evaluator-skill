# Working Conventions

## File Organization

| Directory | Purpose | When Modified |
|-----------|---------|---------------|
| `references/` | Skill runtime - rubric, calibration | Rarely; requires decision log entry |
| `assets/` | Skill runtime - output templates | Rarely; requires decision log entry |
| `memory-bank/` | Development context | Frequently; as decisions/progress evolve |
| `scripts/` | Utility scripts | As needed |

## Change Control

### Protected Files (Require Explicit Approval)

These files define the skill's behavior. Changes require:
1. User explicitly approves the change
2. Entry added to `decisions.md` with rationale

- `references/rubric.md`
- `references/level-profiles.md`
- `references/xyz-examples.md`
- `assets/output-template.md`
- `SKILL.md`

### Open Files (Normal Development)

- `memory-bank/*` - Update freely as context evolves
- `scripts/*` - Normal development workflow
- `CLAUDE.md` - Update as project rules evolve

## Naming Conventions

- **Dimensions:** D1, D2, ... D7 (always uppercase D + number)
- **Gates:** G1, G2, ... (always uppercase G + number)
- **Levels:** Junior, Mid, Senior, Staff/Principal, EM/Manager
- **Confidence:** High, Medium, Low (capitalized)
- **XYZS components:** X, Y, Z, S (always uppercase)

## Documentation Style

- Use tables for structured data
- Use code blocks for JSON examples
- Keep markdown files scannable (headers, bullets, tables)
- No emojis unless explicitly requested

## Scoring Rules

- Dimension scores: 1.0-4.0 (half-steps allowed: 2.5, 3.5)
- XYZS bullet scores: 0-4 (integers only)
- Composite: weighted sum normalized to 0-100
- Always calibrate expectations to inferred level
