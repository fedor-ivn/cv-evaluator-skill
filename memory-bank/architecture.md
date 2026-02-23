# Architecture

## Overview

CV-Eval is a Claude Code skill that evaluates CV/resume quality using multi-dimensional scoring. It operates in "intrinsic mode" - assessing CV quality independent of any specific job description.

## Data Flow

```
User invokes /cv-eval with CV
        |
        v
+-------------------+
| 1. Parse CV       | Extract sections, bullets, metadata
+-------------------+
        |
        v
+-------------------+
| 2. Gate Check     | G1: Minimum content (>=1 Experience/Project, >=2 entries)
+-------------------+
        |
        v (pass)
+-------------------+
| 3. Level Detect   | Infer Junior/Mid/Senior/Staff/EM + confidence
+-------------------+     (uses level-profiles.md)
        |
        v
+-------------------+
| 4. XYZS Analysis  | Score each bullet 0-4 on X/Y/Z/S components
+-------------------+     (uses xyz-examples.md)
        |
        v
+-------------------+
| 5. Dimension      | Score D1-D7 on 1-4 scale, level-calibrated
|    Scoring        |     (uses rubric.md + level-profiles.md)
+-------------------+
        |
        v
+-------------------+
| 6. Composite      | Weighted sum -> normalize to 0-100
+-------------------+
        |
        v
+-------------------+
| 7. Output         | Structured JSON per output-template.md
+-------------------+
```

## Component Responsibilities

| Component | Input | Output | Reference Files |
|-----------|-------|--------|-----------------|
| Gate Check | Parsed CV | Pass/Fail | rubric.md (section 2.4) |
| Level Detect | CV signals | Level + confidence | level-profiles.md |
| XYZS Analysis | Bullets | Per-bullet 0-4 scores | xyz-examples.md |
| Dimension Scoring | CV + level | D1-D7 scores (1-4) | rubric.md |
| Composite | D1-D7 scores | 0-100 normalized | rubric.md (section 2.3) |

## Dimensions

| ID | Name | Weight | Layer |
|----|------|--------|-------|
| D1 | Impact & Achievement | 25% | Bullet |
| D2 | Quantification | 20% | Bullet |
| D3 | Clarity & Conciseness | 15% | Bullet + Document |
| D4 | Structure & Formatting | 15% | Document + Section |
| D5 | Career Progression | 10% | Document + Section |
| D6 | Technical Signal | 10% | Section + Bullet |
| D7 | Spelling & Grammar | 5% | Document |

## Future: JD Alignment (v2.0)

Step 6 in SKILL.md is reserved for JD-alignment mode. Not yet implemented.
