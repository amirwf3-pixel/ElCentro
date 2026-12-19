# Method and Validation — Figure 18 (El Centro 1940 NS tripartite spectrum)

Technical documentation for `Figure18.m`. Verified results are labeled; everything else is
assumption or limitation.

## 1. Input record

- File: `elcentro_NS.txt` — 1940 El Centro earthquake, North–South component.
- **Distribution:** the accelerogram is intentionally **not** included in this repository
  (the source states no redistribution terms). Obtain `elcentro_NS.dat` from the source
  below and save it as `elcentro_NS.txt` next to `Figure18.m` (see README, "Input data").
- **Provenance** (established by exact data comparison): byte-identical to `elcentro_NS.dat`
  distributed at <http://www.vibrationdata.com/elcentro.htm> (2688/2688 samples equal,
  max |Δ| = 0; only line endings differ). That page credits PEER
  (<http://peer.berkeley.edu/research/motions/>) and CIT-SMARTS (Caltech EERL) as the original
  source; data type "Corrected".
- **Verified** from the file: 2688 samples, t = 0 … 53.74 s, Δt = 0.02 s; column 1 = time (s),
  column 2 = acceleration (g); PGA = 0.3487 g at t = 2.12 s.
- The script uses the file exactly as provided — **no** baseline correction, filtering, or other
  preprocessing is applied.

## 2. Response quantities and units

Linear SDOF oscillator with viscous damping ζ, relative displacement u(t), ω = 2π/T:

| Quantity | Definition | Unit in this project |
|---|---|---|
| Sd | max\|u\| | in |
| Sv | ω · max\|u\| (pseudo-velocity) | in/s |
| Sa | ω² · max\|u\| (pseudo-acceleration) | in/s², or g after ÷ 386.4 |

- Tripartite guide relationships plotted: **Sv = 2π·Sd/T** (constant-Sd lines, Sd in inches) and
  **Sa = 2π·Sv/T** (constant-Sa lines, Sa in g).
- Unit conversion: acceleration is converted g → in/s² by **× 386.4**.

## 3. Time integration

- **Nigam–Jennings exact step solution** (Nigam & Jennings, 1969) for excitation varying linearly
  between internal steps (coefficients AA, BB, CC, DD + ramp/step terms in the script).
- The accelerogram is linearly interpolated onto an internal step **h = 0.001 s** (≈ 20× finer than
  the record interval), giving a piecewise-linear excitation history of 53,740 steps.
- The response history starts from rest; max\|u\| is recorded at the end of **every** internal step
  (peak-sampling effect on spectral peaks bounded at ≈ 0.3 % in development checks).

## 4. Discretization

- Periods: **241** logarithmically spaced values, **0.01–10 s**.
- Damping ratios: **ζ = 0, 0.5, 1, 2, 5, 10 %**.
- Output: Sv matrix **241 × 6** (in/s). All values finite and positive (verified).

## 5. Validation evidence

**Verified (manual MATLAB runs, R2025a, by the project author):** normal execution; execution from
an unrelated working directory; missing-input error path; input restoration; 241 periods; 241 × 6
Sv; all values finite and positive.

**Verified (u_max at ζ = 2 % vs textbook worked example — Chopra, *Dynamics of Structures*):**

| T (s) | MATLAB (in) | Textbook (in) | diff |
|---|---|---|---|
| 0.5 | 2.4928 | 2.48 | 0.5 % |
| 1.0 | 6.6258 | 6.61 | 0.2 % |
| 2.0 | 8.8703 | 8.84 | 0.3 % |

**Development cross-checks** (independent re-implementation of the same recurrence in a non-MATLAB
environment; they validate the algorithm, not the MATLAB rendering): exact step solution vs RK4
reference on the same record, max relative difference 2 × 10⁻³ (median 3 × 10⁻⁴); analytic identity
checks of the step coefficients ≤ 10⁻¹². The u_max fingerprint above also validates record identity,
the 386.4 unit convention, and the response extraction.

## 6. Known limitation: amplitude difference vs the scanned reference

- Independent, grid-calibrated digitization of the scanned reference figure (third-party course
  material; used during development, **not redistributed** in this repository; performed without
  any computed-spectrum tracking prior) gives **drawn / computed ≈ 0.46–0.51 ± 0.11** over
  T = 0.1–2 s (per-ζ means 0.43–0.50). The drawn curves end at T ≈ 3.2 s; no curves are drawn at
  T ≥ 4 s.
- The scan's caption («صاف : با Smoothing» — "smoothed") documents smoothing of the drawn curves.
  Smoothing explains visible shape effects (flattened peaks, uniformly spaced family), but **not**
  the near-uniform ≈ 0.5 level ratio at periods away from the spectral peaks. No amplitude factor,
  normalization, or smoothing bandwidth is documented anywhere in the source materials. **Cause:
  unresolved.**
- `Figure18.m` intentionally applies **no** scaling, smoothing, or normalization: it plots the
  validated raw computation. Any comparison with the scan must account for the level difference.

## 7. Assumptions and scope (explicit)

- **Verified:** file counts/durations/PGA; script input path and error handling; the test results in
  §5; agreement with the textbook example.
- **Assumptions:** the acceleration column is in g (supported by the ≤ 0.6 % textbook agreement and
  the scan's "20% g" annotation); the scanned figure is the "Figure 18" being reconstructed (its
  caption identifies it as such).
- **Not verified:** MATLAB rendering of Persian text (platform-dependent). The scanned reference
  materials are third-party course material (owner-confirmed) and are **not redistributed** in this
  repository; the §6 measurements are the independent digitization results recorded during
  development and stand on their own.
