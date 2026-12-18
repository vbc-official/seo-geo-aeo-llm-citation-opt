#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
