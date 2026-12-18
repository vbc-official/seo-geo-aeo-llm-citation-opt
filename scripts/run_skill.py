#!/usr/bin/env python3
"""Python runner and input validator for seo-geo-aeo-llm-citation-opt."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "305",
  "slug": "seo-geo-aeo-llm-citation-opt",
  "title": "Generative Engine Optimization (GEO/AEO) for AI Answer Citations",
  "description": "Structures web content, entity definitions, verifiable statistics, and direct-answer blocks so LLM search engines (ChatGPT, Perplexity, Google AI Overviews) retrieve and cite the brand accurately.",
  "category": "SEO, Content & Copywriting",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Target AI Prompts & Queries",
      "detail": "10-25 high-intent informational and comparative prompts users ask LLMs in your category."
    },
    {
      "field": "Target URLs or Draft Content",
      "detail": "Pages to optimize for AI retrieval, chunking, and citation."
    },
    {
      "field": "Proprietary Proof & Data",
      "detail": "Original benchmarks, customer stats, pricing facts, integrations, and dated methodology notes."
    },
    {
      "field": "Crawler & Bot Policy",
      "detail": "Decision on allowing `OAI-SearchBot`, `PerplexityBot`, `Googlebot`, and `ClaudeBot` in `robots.txt`."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Benchmark Current AI Visibility",
      "actions": [
        "Run target prompts across Google AI Overviews, Perplexity, and ChatGPT Search to log current brand mentions, cited URLs, and competitor framing.",
        "Identify gaps where the brand is missing or described inaccurately."
      ]
    },
    {
      "stepTitle": "Restructure Headings for Question-Answer Retrieval",
      "actions": [
        "Convert clever or ambiguous H2/H3 headings into explicit, natural-language questions or entity-focused statements.",
        "Place a concise, factual 2-3 sentence direct answer immediately below each heading before expanding into nuance."
      ]
    },
    {
      "stepTitle": "Inject Citation-Worthy Evidence and Tables",
      "actions": [
        "Replace generic claims ('fast', 'industry-leading') with verifiable specifics (latency numbers, SLA percentages, pricing tiers, dated test results).",
        "Format multi-attribute comparisons, step sequences, and definitions as clean HTML tables and bulleted lists."
      ]
    },
    {
      "stepTitle": "Align Entity Signals and Structured Data",
      "actions": [
        "Implement matching `Organization`, `Product`, `FAQPage`, or `Article` JSON-LD with `sameAs` links to authoritative profiles.",
        "Ensure consistent brand positioning statements on G2, Wikipedia/Wikidata (if notable), GitHub, and partner directories."
      ]
    },
    {
      "stepTitle": "Verify Technical Accessibility for AI Crawlers",
      "actions": [
        "Confirm core text and tables render in raw server HTML without client-side JS gating.",
        "Verify `robots.txt` permits intended search/answer bots while respecting any training opt-out preferences."
      ]
    }
  ],
  "rules": [
    "Chunk Rule: Each H2/H3 section should make sense if extracted in isolation as a 150-300 word RAG passage.",
    "Answer-First Rule: First 50 words under a question heading must directly answer the prompt without throat-clearing.",
    "Evidence Density: Include at least 1 concrete metric, named standard, or dated source per major section."
  ],
  "pitfalls": [
    "Burying the core answer after 400 words of storytelling or generic industry background.",
    "Blocking search-focused AI crawlers (`OAI-SearchBot`, `PerplexityBot`) while expecting citations in live AI answers.",
    "Making unsubstantiated superlative claims that LLMs filter out or contradict using third-party reviews."
  ],
  "checklist": [
    "AI Search Visibility baseline log across target prompts and engines.",
    "Refactored page outline with answer-first summary blocks, HTML comparison tables, and cited stats.",
    "Aligned JSON-LD entity schema and third-party profile consistency checklist.",
    "Verified raw-HTML crawlability and `robots.txt` bot-access audit."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
