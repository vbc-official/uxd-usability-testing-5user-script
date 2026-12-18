<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-usability-testing-5user-script.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-usability-testing-5user-script'
)

$ErrorActionPreference = 'Stop'
$SkillId = '284'
$SkillSlug = 'uxd-usability-testing-5user-script'
$RepoUrl = 'https://github.com/vbc-official/uxd-usability-testing-5user-script.git'

$RequiredInputs = @(
    @{ Field = 'Prototype / Build'; Detail = 'Interactive Figma prototype, staging URL, or production flow to be tested.' },
    @{ Field = 'Research Questions'; Detail = '3-5 specific hypotheses or risk areas the team needs answered.' },
    @{ Field = 'Target Participant Profile'; Detail = 'Screening criteria matching real users (role, experience level, device).' },
    @{ Field = 'Session Logistics'; Detail = 'Session duration (typically 30-45 minutes), recording consent, and remote/in-person setup.' }
)
$Checklist = @(
    'Moderator guide with consent intro, warm-up questions, and 4-6 non-leading scenario tasks.',
    'Participant screener criteria and session schedule.',
    'Observation matrix (rainbow spreadsheet) tracking task success and error patterns across all 5 users.',
    'Prioritized findings report with severity ratings and concrete UI recommendations.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Running 5-User Moderated Usability Tests with Non-Leading Tasks'
            Category = 'UI/UX & Design Systems'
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
