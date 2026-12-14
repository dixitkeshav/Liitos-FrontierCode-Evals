# Liitos Track 03 — FrontierCode-style tasks

**Status: two locally verified prototypes; not submission-ready.** AI-assisted authoring. Both tasks use unmodified installed open-source package snapshots, not verified upstream Git checkouts. Upstream commits, original test suites, contributing guides, duplicate issue/PR search, and Docker execution remain unverified because this runtime cannot reach GitHub and has no Docker. No independent model attempts were performed. Difficulty is a hypothesis, not a measured result. Actual authoring time was not reliably recorded; do not invent a duration.

| Task | Base distribution | License | Base twice | Reference twice | Shortcut |
|---|---|---|---|---|---|
| cache-weighted-replacement | cachetools 7.1.4 | MIT | 0, 0 | 100, 100 | 0 |
| signed-timestamp-range | itsdangerous 2.2.0 | BSD-3-Clause | 0, 0 | 100, 100 | 0 |

Each task includes an agent instruction, CPU-only Dockerfile, vendored source with license, original reference patch and solve script, six weighted criteria, deterministic verifier and task README. Only `environment/` is the Docker build context; never give agents this entire repository. The Docker tag pins the Python version, not an immutable image digest. `tools/qc.py` repeats tests on fresh source copies. Reports include individual assertion results. Preliminary reports record two authoring mistakes: an incorrect FIFO regression expectation (replacement changes order), and an integer outside the token encoder's supported range. Both were corrected before the final recorded runs. The cache shortcut incorrectly retains old weight after eviction; the timestamp shortcut fixes only timestamp-return mode. Neither meets all blockers.

## Local reproduction (trusted patches only)

Requires Python 3.13.5, git and patch. No runtime dependencies beyond standard library.

```sh
python tools/qc.py
python tools/grade_patch.py cache-weighted-replacement tasks/cache-weighted-replacement/solution/reference.patch --logs /tmp/cache-grade
python tools/grade_patch.py signed-timestamp-range tasks/signed-timestamp-range/solution/reference.patch --logs /tmp/timestamp-grade
```

Score is zero when a blocker fails; otherwise sum of passed weights / 100. Full success requires >=0.90 and all blockers. `reward.txt` is binary; `reward.json` contains normalized score and per-criterion evidence. The local grader is not a security sandbox: untrusted code must be run in a disposable isolated verifier container. Tests cover public contracts, not exact patch shape. Upstream regression suite and independent alternative implementation checks remain outstanding. The included public regression tests are executed by QC for reference patches; mergeability review of agent-authored tests and unrelated changes is not yet automated.

## Container build (not executed here)

```sh
docker build -t fc-cache tasks/cache-weighted-replacement/environment
docker build -t fc-timestamp tasks/signed-timestamp-range/environment
```

For an agent run, provide only the task instruction and a fresh image, disable network access, collect the patch relative to the clean workspace, and grade on a fresh copy in a separate sandbox with trusted verifier assets. Do not mount solution or rubric into the solver. The TOML files are Harbor-style metadata; native Harbor execution is not validated. Local plain-Docker equivalent is provisional until container smoke tests succeed.

## Calibration

No valid or invalid independent model runs collected; pass@1 and pass@3 unavailable. `tools/pass_at_k.py` implements the requested formula. Before submitting, pin full upstream SHAs, verify equivalent source, run upstream tests, review contributing conventions, verify novelty, pin image digest, execute Docker isolation checks, and run at least five fresh attempts per available model with identical budgets. Record actual time, model versions, run IDs, failed assertions, and invalid runs separately. Do not use oracle or shortcut results as model statistics.

References: https://cognition.com/blog/frontier-code-2.0 ; https://github.com/tkem/cachetools ; https://github.com/pallets/itsdangerous .

Submission must be private, invite `adit294`. GitHub publication not performed in this environment.
