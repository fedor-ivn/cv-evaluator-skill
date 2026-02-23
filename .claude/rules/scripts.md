---
paths:
  - "scripts/**"
---

# Script Testing

## Test Fixtures

Test data lives in `scripts/fixtures/`. Current fixtures:

| File | Purpose |
|------|---------|
| `sample-eval-output.json` | Valid evaluation output with all fields populated |

## Testing `format-cv-eval.sh`

After modifying the formatter script, run:

```bash
./scripts/format-cv-eval.sh scripts/fixtures/sample-eval-output.json
```

**Verify:**
1. Script exits with code 0
2. All sections render (Overview, Dimensions, Priority Improvements, Flags, Summary)
3. No jq errors or null interpolation issues
4. Tables are properly formatted

## Adding New Fixtures

When adding test cases:
1. Place JSON files in `scripts/fixtures/`
2. Name descriptively: `<scenario>-eval-output.json` (e.g., `gate-fail-eval-output.json`)
3. Ensure fixture matches `assets/output-template.md` schema
