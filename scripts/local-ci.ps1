# Local CI runner for mesomian design system (PowerShell)
# Mirrors GitHub Actions CI + E2E workflows
$ErrorActionPreference = "Stop"

Write-Host "========================================"
Write-Host "  MESOMIAN LOCAL CI RUNNER"
Write-Host "========================================"
Write-Host ""

function Pass($msg) {
  Write-Host "✓ $msg" -ForegroundColor Green
}

function Fail($msg) {
  Write-Host "✗ $msg" -ForegroundColor Red
  exit 1
}

Write-Host "[1/4] TypeScript typecheck..."
npm run typecheck
Pass "TypeScript typecheck passed."
Write-Host ""

Write-Host "[2/4] ESLint..."
npm run lint
Pass "ESLint passed."
Write-Host ""

Write-Host "[3/4] Jest unit + accessibility tests..."
npm test
Pass "Tests passed."
Write-Host ""

Write-Host "[4/4] Playwright E2E..."
npm run e2e
Pass "E2E tests passed."
Write-Host ""

Write-Host "========================================"
Write-Host "  ALL CHECKS PASSED" -ForegroundColor Green
Write-Host "========================================"
