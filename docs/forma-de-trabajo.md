# Way of working

What `AGENT_BASE.md` does not repeat at every start. Read it when you open a session and before you close a step. The INGOL documents named here (`PROJECT_PRACTICES.md`, `AUTHORIZATION.md`, `DATOS_Y_RESPALDOS.md`, all in `docs/method/`) are not in this project: the INGOL owner has them, and you ask the owner for them.

## Context and status

- The project's `STATUS.md` is kept at about 300 words: where things stand, what is next, what is blocked. If it grows, trim it; the detail goes in another file.
- You stop at 70 % usage: the owner sees the meter and the agent does not, so warn the owner beforehand. You stop at a clean point, with everything committed and the next session's prompt written in `STATUS.md`.
- With several people working in parallel (the area plan, `.ingol/policies/distribution.yaml`), each area keeps its status and its next session's prompt in `docs/status/<area>.md`, with the area's id. A session in one area writes only that file; `STATUS.md` stays as the project's page and is written by the project owner or by whoever runs the shared area. That way two sessions do not collide when integrating.
- The findings of a review go in the work item's record, `docs/hallazgos/<work item id>.yaml`, not in a common file (skill `hallazgos`).
- With an area plan on `main`, the automatic check (TP-06) stops the pull request that touches files of another area, and the one that is not opened by the owner of the area of its work item (`ingol work new --area`). Touching a shared file (outside every area) or an interface your area provides needs approval (controlled lane). The tests of an interface live in the interface's folder: they belong to the area that provides it and change only with approval.

## Tests on every pull request

- `.github/workflows/tests.yml` runs `ci/run-tests.sh` on every pull request. The first work item replaces that script with the project's test command, written right there (not a link to another file); after that, any change under `ci/` needs approval (controlled lane). What that command reads outside `ci/` (the test configuration, the tests themselves) changes with a normal pull request: the review looks at it.
- With the repository on GitHub, the owner makes both checks mandatory and requires up-to-date branches, so a failing test stops the merge. First look at how the branch is protected: `gh api repos/<owner>/<repo>/rulesets` lists the rulesets; the one that matters is the one with `source_type` Repository and `target` branch whose `conditions.ref_name.include` covers `main` (`~DEFAULT_BRANCH` or `refs/heads/main`). One inherited from the organization is changed in the organization, not here.
  - With no ruleset (classic branch protection): `gh api -X PATCH repos/<owner>/<repo>/branches/main/protection/required_status_checks -F strict=true -f "contexts[]=bootstrap" -f "contexts[]=tests"` (if the branch had no protection, create it first from the repository settings).
  - With a ruleset (there the previous command gives 404), in Bash (in Windows PowerShell 5.1, `>` writes UTF-16 and GitHub rejects it), with the file in the temporary folder and not in the repository: `gh api repos/<owner>/<repo>/rulesets/<id> --jq '{name,target,enforcement,conditions,bypass_actors,rules}' > "${TMPDIR:-/tmp}/regla.json"`; in `rules`, the `required_status_checks` rule carries `"strict_required_status_checks_policy": true` and the checks `{"context": "bootstrap", "integration_id": 15368}` and `{"context": "tests", "integration_id": 15368}` (15368 is GitHub Actions); complete the one that is already there or add it; and send it with `gh api -X PUT repos/<owner>/<repo>/rulesets/<id> --input "${TMPDIR:-/tmp}/regla.json"`, and then delete the file. The PUT replaces the whole list of rules: send all of them, not just the new one.

## Approvals

- An approval record in someone else's name needs the owner's explicit "yes", in the chat, after the final verdict.
- Cite a decision only if its scope is exactly what was approved. A condition attached to an approval is part of what was delivered.
- If the project has `.ingol/policies/approvers.yaml`, approval of whatever it lists is an APPROVED GitHub review, on the pull request's latest commit, by someone on that list who did not open the pull request: the review of whoever opened it never counts, and any new commit makes it stale. Without that policy the usual approval record applies. Turning it on takes two people (`ingol init --person login:Name`).
- Detail: INGOL's AUTHORIZATION.md, «Approval records and conditions».

## Taking care of the machine and the work

- Close what you open: no window or background process stays on the owner's machine. To restart something, stop the previous one first.
- Save before a manual test: a local commit before changing anything by hand. You undo it from an explicit copy, never with `git checkout -- <file>` on uncommitted work.
- Before closing a fix that a review proposed, check whether an owner decision already covers that behavior: a fix can override a decision.
- Waiting: say how long what runs in the background should take. If it runs over, look at the output and report without being asked.

## Architecture

The project's architecture lives in `docs/architecture/ARCHITECTURE.md`. It is completed from the approved proposal before the first work item that builds, and it is read before each work item. Changing any file in `docs/architecture/` is a critical change that whoever decides approves.

## Sketch before building (D-273)

Deep building (tests, reviews, integration) on something misunderstood is the most expensive waste. So:

1. Before touching anything, a few lines: what you understood, what will not be touched, how the owner will know it is right.
2. If the result is something the owner sees, or the request can be read two ways: a sketch (a static HTML page marked **SKETCH**, with sample or real data, without tests or reviews). In a fix, the sketch shows the before and after of the part that changes.
3. Only if a sketch cannot show it: a version that works, without the heavy pass.
4. Deep building, only on what the owner approved. The owner's words are written in the contract.

A small change with no ambiguity (a word, a color) is made directly and shown, but the heavy pass waits for the "yes". Detail: INGOL's PROJECT_PRACTICES.md, «Sketch before building».

## Reuse before writing

Before writing a function, look in the code for one that already fits. If two places do the same thing with different values, make one function with parameters and not a copy with fixed values. The review checks this.

## Review: how it is launched

- The `revisor-criterio` agent has its model fixed in its definition. It belongs to INGOL's kits and `ingol init` does not install it: the INGOL owner installs it with the kits installer. It has read-only tools (no Edit or Write).
- A subagent launched with a generic type and without `model` runs on the session's model, not on the role's. Without the fixed agent or without a `model` resolved from the role, it is not a review of that role.
- The review record (in the PR text) carries the model identifier that the subagent reports, not the role.

## Models by role

| Role | What for | Claude (alias) |
|---|---|---|
| `criterio` | Where a mistake costs a cycle: reviews, deciding a serious finding, the architecture | `opus` |
| `construccion` | Building, fixing findings, keeping records and documents | `sonnet` |
| `mecanico` | Extracting, inventorying, normalizing: high volume and easy to check | `haiku` |

- When launching a generic subagent, pass the `model` of its role; the kits' agents (`revisor-criterio`, `arquitecto`, `probador`) already have it fixed and it is not changed. If you pick another role, say so in one line and why.
- Claude Code resolves the alias to the latest version; the record carries the identifier that the subagent reports. Which family goes in each role is decided by INGOL (INGOL's MODEL_SELECTION.md); if it changes, it arrives as an update of this guide.
- `.ingol/policies/routing.yaml` names `different-model-family-for-independent-review`: it applies to INGOL's own gates (skipping the adapter, the dogfooding one, the commercial one), not to the project's work. An ordinary review does not ask for another family: a subagent with fresh context is enough, and another family (Codex) is added only when the owner asks for it, for the highest risk (INGOL's PROJECT_PRACTICES.md, «Who reviews, and the record»). A Claude review on Claude is not a deviation.

## Going back to INGOL

- Improvements to the way of working (how you start, how you check, how you manage context) are left as a file in INGOL's improvements inbox, INGOL's `docs/mejoras-entrantes/`, which has its `LEEME.md` with the format. What belongs to the application is solved here and not carried over.
- The table of test data (numbers only, never names, paths or descriptions) is left from the first work item that uses the rule and at the latest every five. What it carries and how it is calibrated: INGOL's PROJECT_PRACTICES.md, «Returning data to INGOL». If the customer asks that nothing leave the project, it is not left and it is noted as a preference.

## What lives outside the repository

The application's data, the transcripts and everything the repository does not store are inventoried in `docs/inventario-de-archivos.md` (where each thing is) and are backed up: the copy is encrypted before it leaves the machine and is restored to test it before it is trusted, as INGOL does (INGOL's DATOS_Y_RESPALDOS.md, «Los respaldos»). Temporary files go to the system's temporary folder and are deleted by whoever creates them, also if a run is interrupted.
