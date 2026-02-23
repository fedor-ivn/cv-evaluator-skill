# CV-Eval Project

## Development Context

When working on this project, read `memory-bank/` for:
- **architecture.md** - System design, data flow, component relationships
- **decisions.md** - Past decisions and rationale (prevents re-litigating)
- **conventions.md** - Working agreements, code style, naming patterns
- **progress.md** - Current state, active work, next steps

## Skill Runtime (Separate Concern)

The skill workflow uses these files directly during `/cv-eval` execution:
- `references/rubric.md` - Evaluation dimensions, scoring scales, hard constraints
- `references/level-profiles.md` - Level inference and calibration
- `references/xyz-examples.md` - XYZS bullet scoring (0-4 scale)
- `assets/output-template.md` - Required JSON output structure

**Do not conflate development docs with skill runtime docs.**

## Critical Rules

1. **No rubric drift** - Changes to `references/rubric.md` require explicit user approval and must be logged in `memory-bank/decisions.md`
2. **No schema drift** - Changes to `assets/output-template.md` require explicit user approval and must be logged in `memory-bank/decisions.md`
3. **Consistency** - All scoring logic must trace back to the rubric; never invent new criteria
4. **Bias guardrails** - Follow hard constraints in rubric section 4; disclose uncertainty
