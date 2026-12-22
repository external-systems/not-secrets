# AGENTS.md

Public placeholder values for external-systems fleets. This flake owns the
values schema, the lib and the guard checks; the private
external-systems/secrets imports them and supplies the real values. Both
must keep the same output shape, so a consumer can swap one for the other
with `--override-input`.

## Where things are
- The placeholder values: `values/` (RFC 5737/3849/7042/2606 ranges, all-zero Storage Box ids).
- The schema and the pure helpers: `schema/`, `lib/` (`lib/tests.nix`: eval tests).
- What secrets imports: `flakeModules/values.nix` (turns `values/` into the `values`, `lib`, `modules.schema`, `schemaVersion` and `flakeModules` outputs) and `flakeModules/checks.nix` (the guards). A change to either reaches secrets at its next `nix flake update not-secrets`.
- The standard files (`flake.nix`, `devenv.*`, `documentation/`, `.github/`, `.vscode/`) are the same in every org repo: `references/flake-standard.md` in the external-systems skill. CI changes are pkgs PRs, never made here.

## Tool loop
- The shell is devenv. If `DEVENV_ROOT` is unset, run commands with `devenv shell -- <cmd>`.
- `git add` new files before any `nix` command.
- `fmt`, then `check`. Both must pass before a change is done.
- After `nix flake update org-pkgs`, run `sync-locks` in the same commit.

## Rules
- Load the `nix-style` skill before editing any `.nix` file.
- No dev-only inputs: formatting and docs come from org-pkgs (nix-style skill).
- Never put a real value here: `checks.placeholders-only` fails on anything outside the documentation ranges.
- A new host, link, network, domain, port or storage box lands here first, then in secrets (`checks.shape-parity`).
- Work on a branch and open a PR. Never push to `main`. Push with `push`, never bare `git push`: the check is local (the `pre-push` hook runs `check`; GitHub Actions checks nothing) and `push` posts the status `local / flake-check` a merge needs.
