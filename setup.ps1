# Installs the spec-driven-dev and adp skills on Windows. See setup.sh for what it does.
#   irm https://raw.githubusercontent.com/0xPuncker/ai-spec-driven/main/setup.ps1 | iex
$ErrorActionPreference = "Stop"

$skills = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $env:USERPROFILE ".claude\skills" }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "git is required" }
$tmp = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid())

function Install-Skill($repo, $name, $items) {
    $src = Join-Path $tmp $repo
    git -c advice.detachedHead=false clone --quiet --depth 1 "https://github.com/0xPuncker/$repo.git" $src
    if ($LASTEXITCODE -ne 0) { throw "could not download $repo" }
    $target = Join-Path $skills $name
    New-Item -ItemType Directory -Force $target | Out-Null
    foreach ($item in $items) {
        $dest = Join-Path $target $item
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Recurse -Force (Join-Path $src $item) $dest
    }
    Write-Host "Installed $name in $target"
}

try {
    Install-Skill "ai-spec-driven" "spec-driven-dev" @("SKILL.md", "new-project.sh", "references", "templates", "starter")
    if (Test-Path (Join-Path $skills "adp\.git")) {
        Write-Host "Kept adp (it is a git clone, update it with git)"
    } else {
        Install-Skill "adp" "adp" @("SKILL.md", "templates")
    }
} finally {
    if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
}
Write-Host "Restart Claude Code. Run new-project.sh from Git Bash to add the starter files to a project."
