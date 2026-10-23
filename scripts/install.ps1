$ErrorActionPreference = "Stop"

$PackageName = if ($env:ACTOR_NPM_PACKAGE) { $env:ACTOR_NPM_PACKAGE } else { "@useactor/cli" }

function Require-Command($Name) {
  if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
    throw "Actor install requires $Name."
  }
}

Require-Command "node"
Require-Command "npm"

$NodeVersion = (& node -p "process.versions.node").Trim()
$NodeMajor = [int]($NodeVersion.Split(".")[0])
if ($NodeMajor -lt 22) {
  throw "Actor requires Node.js 22.14 or newer. Found v$NodeVersion."
}

Write-Host "Installing Actor CLI from npm package $PackageName..."
npm install --global $PackageName

Write-Host "Verifying actor..."
actor --help | Out-Null

Write-Host "Actor CLI installed. Run: actor"
