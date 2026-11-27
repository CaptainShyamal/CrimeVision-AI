$ErrorActionPreference = "Stop"
$WorkspaceRoot = $PSScriptRoot
Set-Location "$WorkspaceRoot\research-engine"

$env:HF_HOME = "$WorkspaceRoot\.cache\huggingface"
$env:TRANSFORMERS_CACHE = "$WorkspaceRoot\.cache\huggingface\hub"
$env:HF_HUB_OFFLINE = "1"
$env:TRANSFORMERS_OFFLINE = "1"
$env:TORCH_HOME = "$WorkspaceRoot\.cache\torch"
$env:TEMP = "$WorkspaceRoot\.temp"
$env:TMP = "$WorkspaceRoot\.temp"
$env:CONFORMAL_ARTIFACT_PATH = "models/uca_conformal_v3.json"
$env:CORS_ALLOWED_ORIGINS = "http://localhost:3000,http://127.0.0.1:3000"
$env:RESEARCH_API_HOST = "127.0.0.1"
$env:APP_ENV = "development"

python -m uvicorn main:app --host 127.0.0.1 --port 8001
