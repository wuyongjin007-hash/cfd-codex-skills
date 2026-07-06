# CFD Skill Ecosystem Notes

These notes summarize useful design ideas from public CFD and CAE skill ecosystems without copying their content.

## Patterns Worth Reusing

- Keep solver execution reproducible with generated scripts or journals.
- Separate broad workflow guidance from solver-specific references.
- Preserve logs, summaries, and artifacts as evidence.
- Treat mesh checks, convergence gates, and physics sanity checks as first-class workflow steps.
- Prefer small, composable skills over one large CFD encyclopedia.

## Related Directions

- AI CFD research workflows often include literature review, hypothesis generation, meshing, solver execution, postprocessing, and report writing.
- HPC-oriented OpenFOAM and SU2 skills emphasize cluster execution, MPI settings, mesh generation, and ParaView postprocessing.
- Fluent automation benefits from a journal-first path on Windows because it is stable, scriptable, and compatible with existing Workbench/Fluent projects.
- PyFluent is useful for deeper automation, but dependency and Fluent-version compatibility should be checked before making it the primary path.

## This Skill's Position

`fluent-cfd` is intentionally local and practical:

- It targets ANSYS Fluent 2022 R1 on Windows.
- It defaults to journal batch execution.
- It includes PyFluent diagnostics but does not require PyFluent.
- It focuses on reliable setup, execution, and verification rather than replacing CFD engineering judgment.
