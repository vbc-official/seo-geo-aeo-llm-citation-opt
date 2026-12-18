<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-geo-aeo-llm-citation-opt.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-geo-aeo-llm-citation-opt'
)

$ErrorActionPreference = 'Stop'
$SkillId = '305'
$SkillSlug = 'seo-geo-aeo-llm-citation-opt'
$RepoUrl = 'https://github.com/vbc-official/seo-geo-aeo-llm-citation-opt.git'

$RequiredInputs = @(
    @{ Field = 'Target AI Prompts & Queries'; Detail = '10-25 high-intent informational and comparative prompts users ask LLMs in your category.' },
    @{ Field = 'Target URLs or Draft Content'; Detail = 'Pages to optimize for AI retrieval, chunking, and citation.' },
    @{ Field = 'Proprietary Proof & Data'; Detail = 'Original benchmarks, customer stats, pricing facts, integrations, and dated methodology notes.' },
    @{ Field = 'Crawler & Bot Policy'; Detail = 'Decision on allowing `OAI-SearchBot`, `PerplexityBot`, `Googlebot`, and `ClaudeBot` in `robots.txt`.' }
)
$Checklist = @(
    'AI Search Visibility baseline log across target prompts and engines.',
    'Refactored page outline with answer-first summary blocks, HTML comparison tables, and cited stats.',
    'Aligned JSON-LD entity schema and third-party profile consistency checklist.',
    'Verified raw-HTML crawlability and `robots.txt` bot-access audit.'
)

$WorkflowSteps = @(
    @{ Step = 'Benchmark Current AI Visibility'; Actions = @('Run target prompts across Google AI Overviews, Perplexity, and ChatGPT Search to log current brand mentions, cited URLs, and competitor framing.', 'Identify gaps where the brand is missing or described inaccurately.') },
    @{ Step = 'Restructure Headings for Question-Answer Retrieval'; Actions = @('Convert clever or ambiguous H2/H3 headings into explicit, natural-language questions or entity-focused statements.', 'Place a concise, factual 2-3 sentence direct answer immediately below each heading before expanding into nuance.') },
    @{ Step = 'Inject Citation-Worthy Evidence and Tables'; Actions = @('Replace generic claims (''fast'', ''industry-leading'') with verifiable specifics (latency numbers, SLA percentages, pricing tiers, dated test results).', 'Format multi-attribute comparisons, step sequences, and definitions as clean HTML tables and bulleted lists.') },
    @{ Step = 'Align Entity Signals and Structured Data'; Actions = @('Implement matching `Organization`, `Product`, `FAQPage`, or `Article` JSON-LD with `sameAs` links to authoritative profiles.', 'Ensure consistent brand positioning statements on G2, Wikipedia/Wikidata (if notable), GitHub, and partner directories.') },
    @{ Step = 'Verify Technical Accessibility for AI Crawlers'; Actions = @('Confirm core text and tables render in raw server HTML without client-side JS gating.', 'Verify `robots.txt` permits intended search/answer bots while respecting any training opt-out preferences.') }
)
$Rules = @(
    'Chunk Rule: Each H2/H3 section should make sense if extracted in isolation as a 150-300 word RAG passage.',
    'Answer-First Rule: First 50 words under a question heading must directly answer the prompt without throat-clearing.',
    'Evidence Density: Include at least 1 concrete metric, named standard, or dated source per major section.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Generative Engine Optimization (GEO/AEO) for AI Answer Citations'
            Category = 'SEO, Content & Copywriting'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
