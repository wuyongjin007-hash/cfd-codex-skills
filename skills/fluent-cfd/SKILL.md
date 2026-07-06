---
name: fluent-cfd
description: Automate and review ANSYS Fluent CFD workflows on Windows, especially Fluent journal batch runs, mesh checks, steady MRF cases, residual/transcript verification, case/data deliverables, and optional PyFluent diagnostics. Use when Codex is asked to run, repair, plan, validate, or document Fluent CFD simulations.
---

# Fluent CFD

## Core Rule

Prefer Fluent journal batch execution for reproducible local work. Use PyFluent only for diagnostics or when the user explicitly asks for Python control.

Default local Fluent path:

```powershell
D:\Program Files\ANSYS Inc\v221\fluent\ntbin\win64\fluent.exe
```

Default batch pattern:

```powershell
& "D:\Program Files\ANSYS Inc\v221\fluent\ntbin\win64\fluent.exe" 3ddp -g -t4 -i "<journal.jou>"
```

## Workflow

1. Inspect the case inputs before running.
   - Confirm Fluent version, case/data paths, journal path, working directory, and available cores.
   - Check `AWP_ROOT221`; on this host it should point to `D:\Program Files\ANSYS Inc\v221`.
   - If a case, mesh, or journal path contains non-ASCII characters, copy the working files to an ASCII-only workspace first. Fluent 2022 R1 journals can misread Chinese paths.

2. Build or review the journal.
   - Start a transcript with `/file/start-transcript`.
   - Read case or case-data from an ASCII path.
   - Run `/mesh/check` before solver changes.
   - Write summaries with `/report/summary yes "<summary.txt>"`.
   - Write case/data to a new path. Never overwrite source files unless the user explicitly requests it.

3. For steady MRF cases, verify the minimum setup.
   - `Time` must be `Steady`.
   - Turbulence model should match the intent, commonly `SST k-omega` for wind turbine or rotor external flow.
   - Rotating fluid zone must have frame motion and a physically meaningful angular speed.
   - Inlet, outlet, wall, and interface zones must be named and checked.
   - Read `references/mrf-steady-case.md` when setting or auditing MRF cases.

4. Run in stages.
   - First run a smoke test: read case, mesh check, hybrid initialization, and 10-20 iterations.
   - Then run a pre-convergence stage, usually 200-500 iterations.
   - Continue to the final target only after the smoke and stage-1 transcripts are clean.

5. Verify before reporting success.
   - Read the transcript tail.
   - Confirm Fluent exited normally and no `fluent.exe` or `cx*.exe` processes are left behind.
   - Confirm output case/data files exist and have plausible sizes.
   - Confirm the summary says the intended model settings, such as `Steady`, inlet velocity, and MRF speed.
   - Report residuals and warnings honestly. A completed run is not necessarily a converged solution.

## Bundled Helpers

- `scripts/run_fluent_journal.ps1`: Launch a Fluent journal with the local Fluent 2022 R1 default path.
- `scripts/check_pyfluent.py`: Diagnose PyFluent import and dependency versions without launching Fluent.
- `references/fluent-journal-workflow.md`: Journal patterns, path rules, and common commands.
- `references/mrf-steady-case.md`: Steady MRF checklist based on a 5MW wind-turbine case.
- `references/github-cfd-skills-notes.md`: Notes from related CFD skill ecosystems.

## When PyFluent Is Relevant

Run `scripts/check_pyfluent.py` before relying on PyFluent. On this host, a previous failure was caused by an incompatible protobuf runtime. The expected healthy state is that `import ansys.fluent.core` works and reports the installed `ansys-fluent-core` version.
