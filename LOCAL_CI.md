# Local CI Runner for Mesomian Design System

Run all CI checks locally before pushing or opening a PR. These mirror the GitHub Actions workflows exactly.

## Quick Start

From the `mesomian/` directory, open a terminal in VSCode (Ctrl + \`) and run:

```powershell
# PowerShell (Windows)
./scripts/local-ci.ps1

# Or Bash (Git Bash, WSL, Linux, macOS)
./scripts/local-ci.sh
```

Or run individual checks:

| Check | Command | What it does |
|-------|---------|--------------|
| TypeScript | `npm run typecheck` | `tsc --noEmit` strict mode |
| Lint | `npm run lint` | ESLint + jsx-a11y |
| Tests | `npm test` | Jest + Testing Library + jest-axe (accessibility) |
| E2E | `npm run e2e` | Playwright cross-browser |
| All (local-ci) | `./scripts/local-ci.sh` or `./scripts/local-ci.ps1` | Runs all above in order |

---

## Prerequisites

Install dependencies once:

```powershell
npm ci
```

Install Playwright browsers (first time only):

```powershell
npx playwright install --with-deps
```

---

## Individual Scripts

All scripts are in `scripts/`:

| Script | Purpose |
|--------|---------|
| `scripts/local-ci.sh` | Bash: runs typecheck → lint → test → e2e |
| `scripts/local-ci.ps1` | PowerShell: runs typecheck → lint → test → e2e |
| `scripts/ci-setup.sh` | Install dependencies with npm ci |
| `scripts/run-tests.sh` | Run Jest unit + accessibility tests |
| `scripts/run-e2e.sh` | Run Playwright E2E tests |
| `scripts/bump-version.sh` | Run changeset version |

---

## VSCode Tasks (Optional)

If you want to run CI from the VSCode Command Palette (Ctrl + Shift + P → "Tasks: Run Task"), add this to `.vscode/tasks.json`:

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "mesomian: typecheck",
      "type": "shell",
      "command": "npm run typecheck",
      "problemMatcher": ["$tsc"],
      "group": "build"
    },
    {
      "label": "mesomian: lint",
      "type": "shell",
      "command": "npm run lint",
      "problemMatcher": ["$eslint"],
      "group": "test"
    },
    {
      "label": "mesomian: test",
      "type": "shell",
      "command": "npm test",
      "problemMatcher": [],
      "group": "test"
    },
    {
      "label": "mesomian: e2e",
      "type": "shell",
      "command": "npm run e2e",
      "problemMatcher": [],
      "group": "test"
    },
    {
      "label": "mesomian: all CI",
      "type": "shell",
      "command": "./scripts/local-ci.ps1",
      "problemMatcher": [],
      "group": "build"
    }
  ]
}
```

---

## Expected Output

A successful local CI run looks like:

```text
========================================
  MESOMIAN LOCAL CI RUNNER
========================================

[1/4] TypeScript typecheck...
npm run typecheck
✓ TypeScript typecheck passed.

[2/4] ESLint...
npm run lint
✓ ESLint passed.

[3/4] Jest unit + accessibility tests...
npm test
✓ Tests passed (32/32).

[4/4] Playwright E2E...
npm run e2e
✓ E2E tests passed.

========================================
  ALL CHECKS PASSED
========================================
```

If any step fails, the script stops immediately with a non-zero exit code. Fix the error, then re-run.

---

## Pre-Commit Hook

A Husky pre-commit hook is configured to run ESLint on staged files automatically when you `git commit`. You don't need to run lint manually before every commit, but running `local-ci` before opening a PR is recommended.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `npm ci` fails | Delete `node_modules` and `package-lock.json`, then run `npm ci` again |
| Playwright browsers missing | Run `npx playwright install --with-deps` |
| TypeScript errors | Run `npm run typecheck` and fix reported errors |
| ESLint errors | Run `npm run lint:fix` to auto-fix, then fix remaining manually |
| Test failures | Run `npm test` to see which test failed and why |
| E2E timeouts | Ensure Vite dev server can start on port 3000; check firewall |

---

## What These Match on GitHub Actions

| Local Command | GitHub Workflow |
|---------------|-----------------|
| `npm run typecheck` | `.github/workflows/ci.yml` → `typecheck` job |
| `npm run lint` | `.github/workflows/ci.yml` → `lint` job |
| `npm test` | `.github/workflows/ci.yml` → `test` job |
| `npm run e2e` | `.github/workflows/e2e.yml` → `playwright` job (all 3 browsers) |
| `./scripts/local-ci.*` | All of the above, sequentially |
