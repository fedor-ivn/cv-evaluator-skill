# Decision Log

Record architectural and design decisions here. Format: ADR-lite.

---

## Template

```
### [YYYY-MM-DD] Decision Title

**Context:** What prompted this decision?

**Decision:** What was decided?

**Rationale:** Why this choice over alternatives?

**Consequences:** What changes as a result?
```

---

## Decisions

### [2026-02-23] Establish Memory Bank for Development Consistency

**Context:** AI coding sessions were at risk of rubric drift and output schema drift due to lack of persistent project memory.

**Decision:** Create `memory-bank/` directory with architecture, decisions, conventions, and progress docs. Reference from `CLAUDE.md`.

**Rationale:**
- CLAUDE.md is the native Claude Code mechanism for project memory
- Separating dev docs from skill runtime docs prevents confusion
- Decision log prevents re-litigating past choices

**Consequences:**
- Future sessions read CLAUDE.md automatically
- Changes to rubric/schema must be logged here
- Development context persists across sessions

---

### [Initial] Intrinsic-Only Evaluation Mode

**Context:** Needed to define initial scope for CV evaluation.

**Decision:** Implement intrinsic quality evaluation only; defer JD-alignment to v2.0.

**Rationale:**
- Intrinsic quality is valuable standalone
- JD-alignment adds significant complexity (semantic matching, keyword extraction)
- Better to ship solid intrinsic mode first

**Consequences:**
- Step 6 in SKILL.md is placeholder
- `evaluation_mode` field in output is always "intrinsic" for now

---

### [Initial] XYZS Scoring at Bullet Level

**Context:** Needed granular feedback on CV bullets.

**Decision:** Adopt XYZS framework (Achievement, Measurement, Method, Scope) with 0-4 scoring per bullet.

**Rationale:**
- Based on Google's XYZ formula (Bock) + Scope addition
- Provides actionable, specific feedback
- Enables systematic rewrite suggestions

**Consequences:**
- D1 and D2 include `bullet_analysis` arrays
- Rewrite suggestions tied to specific XYZS gaps
