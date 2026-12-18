#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="305"
SKILL_SLUG="seo-geo-aeo-llm-citation-opt"
REPO_URL="https://github.com/vbc-official/seo-geo-aeo-llm-citation-opt.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Target AI Prompts & Queries" "10-25 high-intent informational and comparative prompts users ask LLMs in your category."
  printf '  - %s: %s\n' "Target URLs or Draft Content" "Pages to optimize for AI retrieval, chunking, and citation."
  printf '  - %s: %s\n' "Proprietary Proof & Data" "Original benchmarks, customer stats, pricing facts, integrations, and dated methodology notes."
  printf '  - %s: %s\n' "Crawler & Bot Policy" "Decision on allowing `OAI-SearchBot`, `PerplexityBot`, `Googlebot`, and `ClaudeBot` in `robots.txt`."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] AI Search Visibility baseline log across target prompts and engines."
  printf '%s\n' "2. [ ] Refactored page outline with answer-first summary blocks, HTML comparison tables, and cited stats."
  printf '%s\n' "3. [ ] Aligned JSON-LD entity schema and third-party profile consistency checklist."
  printf '%s\n' "4. [ ] Verified raw-HTML crawlability and `robots.txt` bot-access audit."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
