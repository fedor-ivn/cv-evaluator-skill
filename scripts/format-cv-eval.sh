#!/usr/bin/env bash
#
# format-cv-eval.sh - Format CV evaluation JSON into human-readable output
#
# Usage:
#   ./format-cv-eval.sh result.json
#   cat result.json | ./format-cv-eval.sh
#   pbpaste | ./format-cv-eval.sh

set -euo pipefail

# Check for jq
if ! command -v jq &> /dev/null; then
    echo "Error: jq is required but not installed." >&2
    echo "Install with: brew install jq" >&2
    exit 1
fi

# Read input from file argument or stdin
if [[ $# -ge 1 && -f "$1" ]]; then
    INPUT=$(cat "$1")
else
    INPUT=$(cat)
fi

# Validate JSON
if ! echo "$INPUT" | jq empty 2>/dev/null; then
    echo "Error: Invalid JSON input" >&2
    exit 1
fi

# Format output
echo "$INPUT" | jq -r '
# Header
"# CV Evaluation Report\n",

# Meta section
"## Overview\n",
"| Field | Value |",
"|-------|-------|",
"| **Candidate Level** | \(.meta.inferred_level) (\(.meta.inferred_level_confidence) confidence) |",
"| **Role Type** | \(.meta.inferred_primary_role_type) |",
"| **Overall Score** | \(.composite.normalized_score)/100 — **\(.composite.label)** |",
"| **Raw Weighted** | \(.composite.raw_weighted_score)/4.0 |",
"| **Word Count** | ~\(.meta.word_count_approximate) |",
"| **Pages** | ~\(.meta.page_count_approximate) |",
"\n",

# Gate status
"## Gate Check\n",
(if .gates.g1_minimum_content == "Pass"
 then "- G1 Minimum Content: **Pass**\n"
 else "- G1 Minimum Content: **FAIL** — \(.gates.gate_failure_reason)\n"
end),

# Dimension scores table
"## Dimension Scores\n",
"| Dimension | Score | Weight | Confidence |",
"|-----------|-------|--------|------------|",
"| D1: Impact & Achievement | \(.dimensions.d1_impact_achievement.score) | \(.dimensions.d1_impact_achievement.weight) | \(.dimensions.d1_impact_achievement.score_confidence) |",
"| D2: Quantification | \(.dimensions.d2_quantification.score) | \(.dimensions.d2_quantification.weight) | \(.dimensions.d2_quantification.score_confidence) |",
"| D3: Clarity & Conciseness | \(.dimensions.d3_clarity_conciseness.score) | \(.dimensions.d3_clarity_conciseness.weight) | \(.dimensions.d3_clarity_conciseness.score_confidence) |",
"| D4: Structure & Formatting | \(.dimensions.d4_structure_formatting.score) | \(.dimensions.d4_structure_formatting.weight) | \(.dimensions.d4_structure_formatting.score_confidence) |",
"| D5: Career Progression | \(.dimensions.d5_career_progression.score) | \(.dimensions.d5_career_progression.weight) | \(.dimensions.d5_career_progression.score_confidence) |",
"| D6: Technical Signal | \(.dimensions.d6_technical_signal.score) | \(.dimensions.d6_technical_signal.weight) | \(.dimensions.d6_technical_signal.score_confidence) |",
"| D7: Spelling & Grammar | \(.dimensions.d7_spelling_grammar.score) | \(.dimensions.d7_spelling_grammar.weight) | \(.dimensions.d7_spelling_grammar.score_confidence) |",
"\n",

# Key strengths/weaknesses per dimension
"## Dimension Details\n",

"### D1: Impact & Achievement",
"\n**Achievement bullet rate:** \(.dimensions.d1_impact_achievement.achievement_bullet_rate)",
"\n**Responsibility-only bullets:** \(.dimensions.d1_impact_achievement.responsibility_bullet_count)",
"\n\n**Strengths:**",
(.dimensions.d1_impact_achievement.key_strengths | map("- " + .) | join("\n")),
"\n**Weaknesses:**",
(.dimensions.d1_impact_achievement.key_weaknesses | map("- " + .) | join("\n")),
"\n",

"### D2: Quantification",
"\n**Quantification rate:** \(.dimensions.d2_quantification.quantification_rate)",
"\n\n**Strengths:**",
(.dimensions.d2_quantification.key_strengths | map("- " + .) | join("\n")),
"\n**Weaknesses:**",
(.dimensions.d2_quantification.key_weaknesses | map("- " + .) | join("\n")),
"\n",

"### D3: Clarity & Conciseness",
"\n**Strengths:**",
(.dimensions.d3_clarity_conciseness.key_strengths | map("- " + .) | join("\n")),
"\n**Weaknesses:**",
(.dimensions.d3_clarity_conciseness.key_weaknesses | map("- " + .) | join("\n")),
(if (.dimensions.d3_clarity_conciseness.weak_verbs_found | length) > 0
 then "\n**Weak verbs found:** " + (.dimensions.d3_clarity_conciseness.weak_verbs_found | join(", "))
 else "" end),
(if (.dimensions.d3_clarity_conciseness.buzzwords_found | length) > 0
 then "\n**Buzzwords found:** " + (.dimensions.d3_clarity_conciseness.buzzwords_found | join(", "))
 else "" end),
"\n",

"### D4: Structure & Formatting",
"\n**Sections present:** \(.dimensions.d4_structure_formatting.sections_present | join(", "))",
(if (.dimensions.d4_structure_formatting.sections_missing | length) > 0
 then "\n**Sections missing:** " + (.dimensions.d4_structure_formatting.sections_missing | join(", "))
 else "" end),
(if (.dimensions.d4_structure_formatting.length_flag != null and .dimensions.d4_structure_formatting.length_flag != "")
 then "\n**Length flag:** " + .dimensions.d4_structure_formatting.length_flag
 else "" end),
"\n",

"### D5: Career Progression",
"\n**Progression signals:**",
(.dimensions.d5_career_progression.progression_signals | map("- " + .) | join("\n")),
(if (.dimensions.d5_career_progression.stagnation_flags | length) > 0
 then "\n**Stagnation flags (context only):**\n" + (.dimensions.d5_career_progression.stagnation_flags | map("- " + .) | join("\n"))
 else "" end),
(if (.dimensions.d5_career_progression.gap_flags | length) > 0
 then "\n**Gap flags (context only):**\n" + (.dimensions.d5_career_progression.gap_flags | map("- " + .) | join("\n"))
 else "" end),
"\n",

"### D6: Technical Signal",
"\n**Skills list size:** \(.dimensions.d6_technical_signal.skills_list_size)",
"\n**Over-listing:** \(if .dimensions.d6_technical_signal.over_listing_flag then "Yes" else "No" end)",
"\n**Categorized:** \(if .dimensions.d6_technical_signal.categorized_flag then "Yes" else "No" end)",
"\n**Depth assessment:** \(.dimensions.d6_technical_signal.depth_signal_assessment)",
"\n",

"### D7: Spelling & Grammar",
"\n**Error count:** ~\(.dimensions.d7_spelling_grammar.error_count_approximate)",
"\n**Tense consistency:** \(.dimensions.d7_spelling_grammar.tense_consistency)",
(if (.dimensions.d7_spelling_grammar.errors_found | length) > 0
 then "\n**Errors found:**\n" + (.dimensions.d7_spelling_grammar.errors_found | map("- " + .) | join("\n"))
 else "" end),
"\n",

# Priority improvements
"## Priority Improvements\n",
(.priority_improvements | map(
  "**\(.rank). [\(.dimension)]** \(.issue)\n   - \(.suggestion)" +
  (if .example_before != null and .example_before != ""
   then "\n   - Before: _\(.example_before)_\n   - After: _\(.example_after)_"
   else "" end)
) | join("\n\n")),
"\n",

# Flags
"## Flags\n",
(if (.flags.hard_flags | length) > 0
 then "**Hard flags (critical):**\n" + (.flags.hard_flags | map("- " + .) | join("\n")) + "\n"
 else "" end),
(if (.flags.soft_flags | length) > 0
 then "**Soft flags (context):**\n" + (.flags.soft_flags | map("- " + .) | join("\n")) + "\n"
 else "" end),
(if (.flags.bias_guardrail_notes | length) > 0
 then "**Bias guardrail notes:**\n" + (.flags.bias_guardrail_notes | map("- " + .) | join("\n")) + "\n"
 else "" end),

# Summary
"\n## Summary\n",
.summary_narrative,
"\n",

# Top rewrite suggestions (D1)
"\n## Top Bullet Rewrites (Impact)\n",
(.dimensions.d1_impact_achievement.top_rewrite_suggestions | map(
  "**Original (XYZS \(.xyzs_before)):** \(.original)\n**Rewritten (XYZS \(.xyzs_after)):** \(.rewritten)\n**Pattern:** \(.pattern_applied)" +
  (if .data_needed != null and .data_needed != "" then "\n**Data needed:** \(.data_needed)" else "" end)
) | join("\n\n---\n\n")),
"\n"
'
