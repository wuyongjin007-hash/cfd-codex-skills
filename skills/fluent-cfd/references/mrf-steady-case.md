# Steady MRF Case Checklist

Use this reference when creating or auditing steady rotating machinery CFD cases in Fluent.

## Required Setup Checks

- Solver is 3D, pressure-based, double precision when the case size justifies it.
- Time model is `Steady`.
- Turbulence model matches the physics. For wind turbine external flow, prefer SST k-omega for the first engineering pass.
- Rotating fluid cell zone has frame motion enabled.
- Angular speed is in `rad/s`, not rpm.
- Rotation axis and origin match the actual rotor geometry.
- Stationary outer fluid zone has no frame motion.
- Inlet and outlet are far enough from the rotor for the intended accuracy.
- Interfaces between rotating and stationary domains are paired or represented correctly.

## 5MW Wind Turbine Defaults From This Host

- Inlet wind speed: `11.4 m/s`.
- Rated rotation speed: `12.1 rpm = 1.267 rad/s`.
- Air density: `1.225 kg/m3`.
- Air viscosity: `1.7894e-05 kg/(m s)`.
- Local Fluent executable: `D:\Program Files\ANSYS Inc\v221\fluent\ntbin\win64\fluent.exe`.

## Evidence To Preserve

- Setup summary showing `Time Steady`, `SST k-omega`, inlet velocity, and MRF speed.
- Mesh check transcript showing cell count and no negative-volume errors.
- Stage transcripts showing initialization and residual progression.
- Warnings, especially turbulent viscosity limits, reverse flow, floating point exceptions, and AMG divergence.

## Do Not Overclaim

A case that runs is not automatically converged. Treat early 20-step and 200-step runs as smoke or pre-convergence evidence. Do not report final Cp, Ct, thrust, or power until force and torque monitors stabilize and residual/mass-balance criteria are met.
