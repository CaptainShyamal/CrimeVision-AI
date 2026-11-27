$ErrorActionPreference = "Stop"
$WorkspaceRoot = $PSScriptRoot
Set-Location "$WorkspaceRoot\frontend-web"

$env:TEMP = "$WorkspaceRoot\.temp"
$env:TMP = "$WorkspaceRoot\.temp"
$env:NEXT_PUBLIC_RESEARCH_API_URL = "http://127.0.0.1:8001"

npm run dev
