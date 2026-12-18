---
name: seo-geo-aeo-llm-citation-opt
description: >-
  Use when: Optimizing high-value guides, documentation, or category pages to earn citations in Google AI Overviews, Perplexity, and ChatGPT Search. Structures web content, entity definitions, verifiable statistics, and direct-answer blocks so LLM search engines (ChatGPT, Perplexity, Google AI Overviews) retrieve and cite the brand accurately. Produces: AI Search Visibility baseline log across target prompts and engines. | Kích hoạt khi cần: Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search - Cấu trúc nội dung web, định nghĩa thực thể, số liệu có thể kiểm chứng và khối trả lời trực tiếp để các công cụ tìm kiếm AI (ChatGPT, Perplexity, Google AI Overviews) truy xuất và trích dẫn chính xác..
---

# Generative Engine Optimization (GEO/AEO) for AI Answer Citations (Tối ưu GEO/AEO giúp thương hiệu được trích dẫn trên AI Search)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-geo-aeo-llm-citation-opt`
> **VI Summary:** Cấu trúc nội dung web, định nghĩa thực thể, số liệu có thể kiểm chứng và khối trả lời trực tiếp để các công cụ tìm kiếm AI (ChatGPT, Perplexity, Google AI Overviews) truy xuất và trích dẫn chính xác.

## 1. When to Use / Khi nào kích hoạt
- Optimizing high-value guides, documentation, or category pages to earn citations in Google AI Overviews, Perplexity, and ChatGPT Search.
- Auditing why competitors are recommended in LLM buying-intent prompts while your brand is omitted.
- Refactoring verbose, narrative-heavy blog posts into extraction-friendly, citation-ready knowledge assets.
- Building an entity-consistent web footprint across owned pages and third-party corroboration sources.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Lead with clear, self-contained answer blocks (40-70 words) directly beneath question-based headings so RAG pipelines extract clean chunks.
- Back claims with specific numbers, dates, named methodologies, and primary-source citations rather than vague adjectives.
- Establish unambiguous entity relationships (Brand -> Category -> Use Case -> Differentiator) consistent across site copy, schema, and external profiles.
- Ensure bots that do not execute heavy JavaScript can read core content in clean semantic HTML and allow approved AI crawlers if visibility is desired.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Target AI Prompts & Queries** | 10-25 high-intent informational and comparative prompts users ask LLMs in your category. |
| **Target URLs or Draft Content** | Pages to optimize for AI retrieval, chunking, and citation. |
| **Proprietary Proof & Data** | Original benchmarks, customer stats, pricing facts, integrations, and dated methodology notes. |
| **Crawler & Bot Policy** | Decision on allowing `OAI-SearchBot`, `PerplexityBot`, `Googlebot`, and `ClaudeBot` in `robots.txt`. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Chunk Rule: Each H2/H3 section should make sense if extracted in isolation as a 150-300 word RAG passage.
- Answer-First Rule: First 50 words under a question heading must directly answer the prompt without throat-clearing.
- Evidence Density: Include at least 1 concrete metric, named standard, or dated source per major section.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Burying the core answer after 400 words of storytelling or generic industry background.
- [!] Blocking search-focused AI crawlers (`OAI-SearchBot`, `PerplexityBot`) while expecting citations in live AI answers.
- [!] Making unsubstantiated superlative claims that LLMs filter out or contradict using third-party reviews.

### Verification Checklist
- [ ] AI Search Visibility baseline log across target prompts and engines.
- [ ] Refactored page outline with answer-first summary blocks, HTML comparison tables, and cited stats.
- [ ] Aligned JSON-LD entity schema and third-party profile consistency checklist.
- [ ] Verified raw-HTML crawlability and `robots.txt` bot-access audit.
