# Run after: gh auth login
# Creates public repo "synapse-vector-studio" and pushes main branch

$ErrorActionPreference = "Stop"
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Set-Location $PSScriptRoot

gh auth status
if ($LASTEXITCODE -ne 0) {
    Write-Host "Not logged in. Run: gh auth login" -ForegroundColor Yellow
    exit 1
}

$repoName = "synapse-vector-studio"
$desc = "Synapse: C++ vector DB with HNSW, KD-Tree, brute-force search, PCA map, and Ollama RAG."

# Create repo and push (skip if remote already exists)
if (-not (git remote get-url origin 2>$null)) {
    gh repo create $repoName --public --source=. --remote=origin --description $desc --push
} else {
    git push -u origin main
}

Write-Host "Done. View at:" -ForegroundColor Green
gh repo view --web
