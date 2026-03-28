param(
  [Parameter(Mandatory = $true)]
  [string]$DevflowRoot
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $PSScriptRoot

$pairs = @(
  @("$here\templates", "$DevflowRoot\templates"),
  @("$here\prompts", "$DevflowRoot\prompts"),
  @("$here\policy", "$DevflowRoot\policy"),
  @("$here\.cursor\rules", "$DevflowRoot\.cursor\rules")
)

foreach ($p in $pairs) {
  $src = $p[0]
  $dst = $p[1]
  if (-not (Test-Path $src)) { throw "Missing source: $src" }
  New-Item -ItemType Directory -Force -Path $dst | Out-Null
  robocopy $src $dst /MIR /NFL /NDL /NJH /NJS | Out-Host
  if ($LASTEXITCODE -ge 8) { throw "robocopy failed: $src -> $dst (code $LASTEXITCODE)" }
}

$siteReadme = Join-Path $here "packaging\devflow\README.md"
if (Test-Path $siteReadme) {
  Copy-Item $siteReadme (Join-Path $DevflowRoot "README.md") -Force
}

Write-Host "Synced templates/prompts/policy/.cursor/rules + README -> $DevflowRoot (tasks/ untouched)"
