#!/usr/bin/env bash
# Local CI runner for mesomian design system
# Mirrors GitHub Actions CI + E2E workflows
set -euo pipefail

echo "========================================"
echo "  MESOMIAN LOCAL CI RUNNER"
echo "========================================"
echo ""

# Colors for output (works in most terminals)
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

pass() {
  echo -e "${GREEN}✓${NC} $1"
}

fail() {
  echo -e "${RED}✗${NC} $1"
  exit 1
}

echo "[1/4] TypeScript typecheck..."
npm run typecheck && pass "TypeScript typecheck passed." || fail "TypeScript typecheck FAILED."
echo ""

echo "[2/4] ESLint..."
npm run lint && pass "ESLint passed." || fail "ESLint FAILED."
echo ""

echo "[3/4] Jest unit + accessibility tests..."
npm test && pass "Tests passed." || fail "Tests FAILED."
echo ""

echo "[4/4] Playwright E2E..."
npm run e2e && pass "E2E tests passed." || fail "E2E tests FAILED."
echo ""

echo "========================================"
echo -e "${GREEN}  ALL CHECKS PASSED${NC}"
echo "========================================"
