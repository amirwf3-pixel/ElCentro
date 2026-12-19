# ElCentro — Tripartite Response Spectrum (MATLAB)

Exact **Nigam–Jennings** response-spectrum analysis of the 1940 El Centro (Imperial Valley)
North–South accelerogram, drawn as the classical tripartite (four-way) logarithmic chart.

## The engineering problem

Earthquake engineering asks how single-degree-of-freedom (SDOF) structures of different natural
periods respond to a given ground motion. This project computes the **elastic response
spectrum** of an undamped-to-lightly-damped SDOF system for damping ratios
**ζ = 0, 0.5, 1, 2, 5, 10 %** and plots the classical **tripartite log–log chart**:
pseudo-velocity response `Sv(T)` as the primary curve set, with the constant-displacement,
constant-velocity and constant-acceleration guide diagonals readable on the same frame.

**Output:** one MATLAB figure — `Sv` (in/s) versus period `T` (s), six damping curves on a
tripartite grid, period axis 0.01–10 s.

## Requirements

- **MATLAB**, base installation only — no toolboxes required (the script uses only base
  functions such as `load`, `plot`, `loglog`, `legend`). Validated with MATLAB **R2025a**
  (user execution; MATLAB is not available in the maintenance environment of this repository).
- The input accelerogram `elcentro_NS.txt` — **not distributed with this repository**
  (see below).

## Input data — how to obtain `elcentro_NS.txt`

The repository intentionally does **not** include the accelerogram: the distribution source
states no redistribution terms. Obtain it yourself and place it next to `Figure18.m`:

1. Download **`elcentro_NS.dat`** from <http://www.vibrationdata.com/elcentro.htm>
   (El Centro, 18 May 1940, North–South component; two columns: time (s), acceleration (g)).
2. Save/rename it as **`elcentro_NS.txt`** in the same folder as `Figure18.m`.
   (`load` accepts either line-ending style; no other conversion is needed.)
3. Expected identity of the file (established by the project's exact-comparison verification):
   - 2688 samples, Δt = 0.02 s, 0–53.74 s; PGA = +0.34873739 g at t = 2.12 s;
   - SHA-256 of the LF-form file as served by the source:
     `4e8cbe84f894b132d733f1d0a657e7f7aa30e5b49be9e2f494c528bf74067e53`
     (a CRLF copy hashes differently; the numeric content is what matters).

If the file is missing, the script stops with the error `ElCentro:missingInput` and the same
instructions.

## Run

1. Put `elcentro_NS.txt` next to `Figure18.m` (see above).
2. In MATLAB, open `Figure18.m` and press **Run** (or `run('/path/to/Figure18.m')` from any
   working folder — the script resolves its input relative to its own location, so the
   MATLAB current folder does not matter).
3. Expected result: one figure with six `Sv` curves (ζ = 0–10 %) on the tripartite log grid.

Self-check values — computed spectral peaks (in/s) at ζ = 0 / 0.5 / 1 / 2 / 5 / 10 %:
`109.964 / 73.907 / 58.843 / 46.627 / 31.738 / 26.102` (periods 0.866 / 0.688 / 0.688 /
0.866 / 0.579 / 0.596 s). Benchmark: SDOF max displacement at ζ = 2 %, T = 0.5 / 1 / 2 s
matches Chopra's textbook values to ≤ 0.6 % (see `METHOD.md` §5).

## Data provenance and rights status

- **Provenance** (established by exact sample-by-sample comparison during development): the
  input file is byte-identical, modulo line endings, to `elcentro_NS.dat` distributed at
  <http://www.vibrationdata.com/elcentro.htm> (2688/2688 samples equal). That page credits the
  Pacific Earthquake Engineering Research Center (<http://peer.berkeley.edu/research/motions/>)
  and names CIT-SMARTS (Caltech EERL, <http://www.eerl.caltech.edu/smarts/smarts.html>) as the
  original source; data type "Corrected" (El Centro Site, Imperial Valley Irrigation District).
- **Redistribution terms: not found / unconfirmed.** The distribution page states no license.
  No permission to redistribute is claimed here — this is precisely why the waveform files are
  **not** part of this repository.
- **No license or legal clearance is claimed for the data.** Users must comply with whatever
  terms the source and its upstream archives attach to the record.
- **Git history note:** the waveform files (and two earlier-removed third-party course scans)
  may still be present in older commits of this repository's history; history was deliberately
  not rewritten.

## Method and validation

Full technical documentation: [`METHOD.md`](METHOD.md) — record handling and units,
piecewise-linear ground-motion interpolation, exact Nigam–Jennings step coefficients
(Newmark average-acceleration equivalence), internal step `dtn = 0.001 s`, peak tracking at
step ends, and validation:

- SDOF benchmark vs Chopra (2020), u_max at ζ = 2 %, T = 0.5/1/2 s: difference ≤ 0.6 %
  (independent C re-implementation of the same algorithm).
- Nigam–Jennings vs classical RK4 reference integration: max relative difference 1.99e-3.
- User-confirmed MATLAB R2025a runs (executed by the repository user, not by the maintenance
  environment): 241 periods computed; `Sv` 241×6 finite and positive; missing-input error
  path behaves as documented.

## Known limitations

- **Amplitude difference vs the course reference figure.** Independent digitization of the
  hand-drawn course reference (third-party material; used during development; **not**
  redistributed here) gives drawn / computed ≈ **0.46–0.51 ± 0.11** over T = 0.1–2 s. The
  cause is **unresolved**; the reference's caption documents curve smoothing but no amplitude
  factor. The script intentionally applies **no scaling or smoothing** (`METHOD.md` §6).
- Geometry: the program uses `axis square` (guide diagonals at 45°) and draws curves across
  T = 0.01–10 s; the course reference showed ≈47° diagonals and curves ending near T ≈ 3.2 s.
- MATLAB rendering of the Persian legend text is platform-dependent.

## License

- **Code and documentation** (`Figure18.m`, `README.md`, `METHOD.md`, `.gitignore`):
  **MIT License** — see [`LICENSE`](LICENSE), `Copyright (c) 2026 amirwf3-pixel`.
  The license covers only the repository owner's original works.
- **Waveform data: out of scope of the MIT license.** The accelerogram is a third-party
  record with unconfirmed redistribution terms (see above). No license or rights claim of any
  kind is made for the data.

## Repository structure

| File | Role |
|---|---|
| `Figure18.m` | The MATLAB script — computes and draws the tripartite chart |
| `METHOD.md` | Technical documentation: method, discretization, units, validation, limitations |
| `LICENSE` | MIT license — owner's code and documentation only (not the data) |
| `elcentro_NS.txt` | **Not included** — input accelerogram; obtain from the source (see above) |
