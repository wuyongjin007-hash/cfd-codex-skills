# cfd-codex-skills

Codex skills for CFD workflows.

## Included skills

### fluent-cfd

`fluent-cfd` is a practical ANSYS Fluent skill for Windows-based CFD automation. It focuses on Fluent journal batch execution, mesh checks, steady MRF setup, transcript and summary verification, and optional PyFluent diagnostics.

It was built from a local ANSYS Fluent 2022 R1 workflow and a 5MW wind-turbine steady MRF case study.

## Install

Copy the skill folder into your Codex skills directory:

```powershell
Copy-Item -Recurse -Force .\skills\fluent-cfd C:\Users\Administrator\.codex\skills\fluent-cfd
```

Or adapt the destination to your own Codex home:

```powershell
Copy-Item -Recurse -Force .\skills\fluent-cfd $env:USERPROFILE\.codex\skills\fluent-cfd
```

Restart Codex after installing so the skill metadata is discovered.

## Local Fluent default

The skill defaults to this Fluent executable path, which you can override in scripts:

```text
D:\Program Files\ANSYS Inc\v221\fluent\ntbin\win64\fluent.exe
```

## What is not included

Large solver artifacts such as `.cas.h5`, `.dat.h5`, `.msh`, and Workbench project files are intentionally not included. This repository contains reusable skill instructions, scripts, and references only.

## License

MIT
