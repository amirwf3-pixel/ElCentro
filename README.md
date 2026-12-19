# ElCentro — Tripartite Response Spectrum of the 1940 El Centro Earthquake

MATLAB reconstruction of *Figure 18*: the tripartite (pseudo-velocity) response spectrum of the
**1940 El Centro, North–South** accelerogram for six damping ratios, computed with the exact
**Nigam–Jennings** step solution. During development the computed spectra were compared against a
scanned hand-drawn reference figure from course lecture notes; that scan is third-party course
material and is **not** redistributed in this repository.

**Engineering problem.** Characterizing the elastic seismic demand of a recorded ground motion: for
each natural period and damping ratio of a single-degree-of-freedom (SDOF) system, compute the
maximum response and present it as a tripartite log–log chart (Sd–Sv–Sa in one figure) — a standard
tool in earthquake engineering.

## Repository structure

| File | Role |
|---|---|
| `Figure18.m` | The MATLAB script — **required to run** |
| `elcentro_NS.txt` | Input accelerogram used by the script — **required**: 2688 samples, Δt = 0.02 s, t = 0–53.74 s; column 1 = time (s), column 2 = acceleration (g) |
| `METHOD.md` | Technical documentation: method, discretization, units, validation, limitations |
| `LICENSE` | MIT license — covers the owner's code and documentation only (not the data files) |
| `elcentro.txt`, `elcentro_EW (1).txt`, `elcentro_UP (1).txt` | Other components/versions of the record archive — **not used** by the script (provenance: see below) |

Only `Figure18.m` + `elcentro_NS.txt` are needed to run the project.

> The scanned reference figure and its source lecture notes were third-party course material, used
> during development for visual comparison only. They are **not** part of this repository and are
> not redistributed or redrawn here (old Git history may still contain them — see
> "License, attribution and provenance").

## Requirements

MATLAB — base functions only, no toolboxes (static code inspection). Tested in MATLAB R2025a.

## Run locally

1. Put `Figure18.m` and `elcentro_NS.txt` in the same folder (e.g. `C:\ElCentro`).
2. In MATLAB, run:
   ```matlab
   run('C:\ElCentro\Figure18.m')     % works from any current folder; no cd needed
   ```
   or open `Figure18.m` in the editor and press **F5**.
3. The script resolves `elcentro_NS.txt` next to itself and raises a clear error
   (`ElCentro:missingInput`) if the file is missing.

## Expected output

One figure window: tripartite log–log chart, T = 0.01–10 s (x), Sv = 0.1–100 in/s (y), six black
curves for damping ζ = 0 / 0.5 / 1 / 2 / 5 / 10 % (top to bottom), gray constant-Sd and constant-Sa
guide grids with labels, frame and Persian axis labels matching the scanned reference. All
241 × 6 spectral values are finite and positive.

## Method (summary)

Exact Nigam–Jennings solution for the linear SDOF response to the accelerogram, treated as
piecewise-linear between samples (internal step 0.001 s); pseudo-velocity **Sv = ω·max|u|** (in/s),
ω = 2π/T; record × 386.4 in/s² (g → in/s²). 241 logarithmic periods × 6 damping ratios. Full
details, tripartite relations, and validation evidence: [`METHOD.md`](METHOD.md).

## Verification status

Manual MATLAB runs (R2025a) confirmed: normal execution PASS; execution from an unrelated working
directory PASS; missing-input detection PASS; 241 periods; Sv dimensions 241 × 6; all spectral
values finite and positive. Maximum SDOF displacement u_max (in) at ζ = 2 %:

| T (s) | This code | Textbook worked example\* |
|---|---|---|
| 0.5 | 2.4928 | 2.48 |
| 1.0 | 6.6258 | 6.61 |
| 2.0 | 8.8703 | 8.84 |

\* Chopra, *Dynamics of Structures*, standard El Centro example. Agreement ≤ 0.6 %.

## Known limitations

- The drawn curves of the scanned reference figure (course material used during development; **not
  redistributed** here) sit at about **half the amplitude** of the computed spectra (independently
  digitized: 0.46–0.51 ± 0.11 over T = 0.1–2 s). The reference's caption documents smoothing of the
  drawn curves; no amplitude factor is documented anywhere, and the level difference is
  **unresolved**. The script intentionally applies no scaling or smoothing — see
  [`METHOD.md`](METHOD.md) §6.
- Persian labels render with platform fonts; glyph quality depends on the OS/MATLAB font setup.
- MATLAB rendering itself is verified only by the manual runs above; the development environment
  had no MATLAB (independent algorithm checks are documented in `METHOD.md` §5).

## License, attribution and provenance

**Code and documentation.** Released under the **MIT License** — see [`LICENSE`](LICENSE)
(`Copyright (c) 2026 amirwf3-pixel`). The license covers only the repository owner's original
code and documentation (`Figure18.m`, `README.md`, `METHOD.md`, `.gitignore`).

**Input data.** The four waveform files are copies of publicly distributed data files from
<http://www.vibrationdata.com/elcentro.htm> (El Centro, 18 May 1940, components NS/EW/UP, time (s)
and acceleration (g)), established by exact data comparison:

- `elcentro_NS.txt`, `elcentro_EW (1).txt`, `elcentro_UP (1).txt` are **byte-identical** to
  `elcentro_NS.dat`, `elcentro_EW.dat`, `elcentro_UP.dat` distributed on that page (every sample
  equal, max |Δ| = 0; only line endings differ). The page credits the Pacific Earthquake
  Engineering Research Center (<http://peer.berkeley.edu/research/motions/>) and names CIT-SMARTS
  (Caltech EERL, <http://www.eerl.caltech.edu/smarts/smarts.html>) as the original source; data
  type "Corrected".
- `elcentro.txt` is a reformatting of the 1559-point "Peknold Version" North–South record
  distributed there as `elcentro.dat` (all 1559 values identical, plus one trailing zero sample at
  t = 31.18 s).

No explicit redistribution license was found on the distribution page; attribution is given here.
**The waveform data files are outside the scope of the MIT license** (`LICENSE`); their
redistribution terms remain unconfirmed.

**Removed course materials.** The scanned reference figure (`Figure 18.png`) and the lecture-notes
PDF (`طیف ترکیبی.pdf`) were third-party course material (the professor's lecture notes), used
during development for visual comparison only. They have been **removed from the repository tree**
and are not redistributed or redrawn here. Old Git history may still contain these blobs; removing
them from history would require a history rewrite or a fresh repository if a rights holder requests
it.


