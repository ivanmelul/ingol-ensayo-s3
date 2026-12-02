# ensayo

@AGENT_BASE.md

Project built with INGOL. **Level 2: team or small business.** Security review by level: **off**. The proposal (`docs/propuesta.md`) says what it is and for whom.

## Zones

None yet: the first work item after the approved proposal writes each one as a zone and a sensitive path.

## Commands

- `ingol doctor`: the project is healthy.
- The tests are set by the proposal; `ingol work lane`, `ingol work new` and `ingol verify run`, as `AGENT_BASE.md` says.

## What needs approval

What the checker requires, for a change outside every zone:

| Lane | What it needs before integrating |
|---|---|
| Fast | Nothing but the CI in green |
| Normal | a review by another agent (`independent_review`) |
| Critical | a review of the checker (`checker_workflow_review`), a review by another agent (`independent_review`), the owner's signature (`owner_approval`) |

The fast lane is closed until the project owner opens it in `.ingol/policies/fast-lane.yaml`, with a critical change. A change in a zone is judged at the zone's level.
