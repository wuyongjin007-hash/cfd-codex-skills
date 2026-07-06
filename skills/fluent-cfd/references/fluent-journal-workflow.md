# Fluent Journal Workflow

## ASCII Workspace Rule

Fluent 2022 R1 can misread non-ASCII paths inside journals. If source data is under a Chinese path, copy the case, mesh, settings, and output target to an ASCII-only workspace before writing journal commands.

Use forward slashes in journals:

```scheme
/file/read-case "C:/work/fluent_case/base.cas.h5"
```

## Minimal Probe Journal

```scheme
/file/set-tui-version "22.1"
/file/start-transcript "C:/work/probe.trn"
/file/read-case "C:/work/base.cas.h5"
/mesh/check
/report/summary yes "C:/work/probe_summary.txt"
/file/stop-transcript
/exit yes
```

## Rated Steady MRF Pattern

```scheme
/file/set-tui-version "22.1"
/file/start-transcript "C:/work/configure.trn"
/file/read-case "C:/work/base.cas.h5"
/file/read-settings "C:/work/rated_steady_mrf.set"
/define/models/steady? yes
/mesh/check
/report/summary yes "C:/work/setup_summary.txt"
/file/write-case "C:/work/rated_steady_mrf.cas.h5"
/file/stop-transcript
/exit yes
```

## Smoke Run Pattern

```scheme
/file/set-tui-version "22.1"
/file/start-transcript "C:/work/smoke.trn"
/file/read-case "C:/work/rated_steady_mrf.cas.h5"
/mesh/check
/solve/initialize/hyb-initialization
/solve/iterate 20
/report/summary yes "C:/work/post_smoke_summary.txt"
/file/write-case-data "C:/work/rated_steady_mrf_smoke.cas.h5"
/file/stop-transcript
/exit yes
```

## Verification Checklist

- Transcript closes normally.
- No `Error Object`, path garbling, or abnormal exit appears.
- Summary has the intended solver model.
- Mesh check reports no negative-volume errors.
- Case/data files were written.
- Residuals and warnings are reported with iteration number and context.
