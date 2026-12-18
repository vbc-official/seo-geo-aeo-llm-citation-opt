# Generative Engine Optimization (GEO/AEO) for AI Answer Citations (Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-geo-aeo-llm-citation-opt` | **License:** MIT

- **EN:** Structures web content, entity definitions, verifiable statistics, and direct-answer blocks so LLM search engines (ChatGPT, Perplexity, Google AI Overviews) retrieve and cite the brand accurately.
- **VI:** **Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search** - Cấu trúc nội dung web, định nghĩa thực thể, số liệu có thể kiểm chứng và khối trả lời trực tiếp để các công cụ tìm kiếm AI (ChatGPT, Perplexity, Google AI Overviews) truy xuất và trích dẫn chính xác.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Generative Engine Optimization (GEO/AEO) for AI Answer Citations** (**Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Optimizing high-value guides, documentation, or category pages to earn citations in Google AI Overviews, Perplexity, and ChatGPT Search.
- Auditing why competitors are recommended in LLM buying-intent prompts while your brand is omitted.
- Refactoring verbose, narrative-heavy blog posts into extraction-friendly, citation-ready knowledge assets.
- Building an entity-consistent web footprint across owned pages and third-party corroboration sources.

**Sample Prompts (EN / VI):**
- *"Use `seo-geo-aeo-llm-citation-opt` to execute Generative Engine Optimization (GEO/AEO) for AI Answer Citations for my current project."*
- *"Áp dụng skill `seo-geo-aeo-llm-citation-opt` (Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Generative Engine Optimization (GEO/AEO) for AI Answer Citations."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Lead with clear, self-contained answer blocks (40-70 words) directly beneath question-based headings so RAG pipelines extract clean chunks.
- Back claims with specific numbers, dates, named methodologies, and primary-source citations rather than vague adjectives.
- Establish unambiguous entity relationships (Brand -> Category -> Use Case -> Differentiator) consistent across site copy, schema, and external profiles.
- Ensure bots that do not execute heavy JavaScript can read core content in clean semantic HTML and allow approved AI crawlers if visibility is desired.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Target AI Prompts & Queries** | 10-25 high-intent informational and comparative prompts users ask LLMs in your category. |
| **Target URLs or Draft Content** | Pages to optimize for AI retrieval, chunking, and citation. |
| **Proprietary Proof & Data** | Original benchmarks, customer stats, pricing facts, integrations, and dated methodology notes. |
| **Crawler & Bot Policy** | Decision on allowing `OAI-SearchBot`, `PerplexityBot`, `Googlebot`, and `ClaudeBot` in `robots.txt`. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Target AI Prompts & Queries": "<10-25 high-intent informational and comparative >",
  "Target URLs or Draft Content": "<Pages to optimize for AI retrieval, chunking, an>",
  "Proprietary Proof & Data": "<Original benchmarks, customer stats, pricing fac>",
  "Crawler & Bot Policy": "<Decision on allowing `OAI-SearchBot`, `Perplexit>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Benchmark Current AI Visibility
  - Run target prompts across Google AI Overviews, Perplexity, and ChatGPT Search to log current brand mentions, cited URLs, and competitor framing.
  - Identify gaps where the brand is missing or described inaccurately.

### Step 2: Restructure Headings for Question-Answer Retrieval
  - Convert clever or ambiguous H2/H3 headings into explicit, natural-language questions or entity-focused statements.
  - Place a concise, factual 2-3 sentence direct answer immediately below each heading before expanding into nuance.

### Step 3: Inject Citation-Worthy Evidence and Tables
  - Replace generic claims ('fast', 'industry-leading') with verifiable specifics (latency numbers, SLA percentages, pricing tiers, dated test results).
  - Format multi-attribute comparisons, step sequences, and definitions as clean HTML tables and bulleted lists.

### Step 4: Align Entity Signals and Structured Data
  - Implement matching `Organization`, `Product`, `FAQPage`, or `Article` JSON-LD with `sameAs` links to authoritative profiles.
  - Ensure consistent brand positioning statements on G2, Wikipedia/Wikidata (if notable), GitHub, and partner directories.

### Step 5: Verify Technical Accessibility for AI Crawlers
  - Confirm core text and tables render in raw server HTML without client-side JS gating.
  - Verify `robots.txt` permits intended search/answer bots while respecting any training opt-out preferences.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Chunk Rule: Each H2/H3 section should make sense if extracted in isolation as a 150-300 word RAG passage.
- Answer-First Rule: First 50 words under a question heading must directly answer the prompt without throat-clearing.
- Evidence Density: Include at least 1 concrete metric, named standard, or dated source per major section.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Burying the core answer after 400 words of storytelling or generic industry background.
- [!] Blocking search-focused AI crawlers (`OAI-SearchBot`, `PerplexityBot`) while expecting citations in live AI answers.
- [!] Making unsubstantiated superlative claims that LLMs filter out or contradict using third-party reviews.

### Verification Checklist
- [ ] AI Search Visibility baseline log across target prompts and engines.
- [ ] Refactored page outline with answer-first summary blocks, HTML comparison tables, and cited stats.
- [ ] Aligned JSON-LD entity schema and third-party profile consistency checklist.
- [ ] Verified raw-HTML crawlability and `robots.txt` bot-access audit.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-geo-aeo-llm-citation-opt.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-geo-aeo-llm-citation-opt` (Windows) or `~/.gemini/config/plugins/seo-geo-aeo-llm-citation-opt` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-geo-aeo-llm-citation-opt/` into `.agents/skills/seo-geo-aeo-llm-citation-opt` or `.claude/skills/seo-geo-aeo-llm-citation-opt`.

### Repository Layout / Cấu trúc tệp
```text
seo-geo-aeo-llm-citation-opt/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-geo-aeo-llm-citation-opt/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
