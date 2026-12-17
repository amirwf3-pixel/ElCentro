# ElCentro
El Centro earthquake data and MATLAB reconstruction of tripartite response spectrum

## Files
- `Figure18.m` — the final MATLAB script (Figure 18: tripartite Sv response spectrum, El Centro 1940 NS).
- `elcentro_NS.txt` — input record used by the script: 2688 samples, column 1 = time (s), column 2 = acceleration (g). Must stay in the same folder as `Figure18.m`.
- `Figure 18.png` — scanned reference figure (visual comparison only).
- `elcentro.txt`, `elcentro_EW (1).txt`, `elcentro_UP (1).txt` — other components; not used by the script.
- `طیف ترکیبی.pdf` — source scan.

## Requirements
MATLAB, base functions only (no toolboxes). Static inspection of the script lists only built-ins
(`load`, `interp1`, `loglog`, `text`, `set`, ...). One figure window is produced.

## Run locally
1. Download `Figure18.m` and `elcentro_NS.txt` into the same folder (e.g. `C:\ElCentro`).
2. In MATLAB, run either of:
   ```matlab
   run('C:\ElCentro\Figure18.m')     % full path; no cd needed
   ```
   or open `Figure18.m` in the editor and press **F5**.
3. The script finds `elcentro_NS.txt` next to itself (current folder does not matter) and raises a
   clear error if the file is missing.
4. Expected result: one log-log tripartite figure with six spectra (damping 0 / 0.5 / 1 / 2 / 5 / 10 %)
   over T = 0.01–10 s, Sv = pseudo-velocity (in/s), with Sd/Sa reference grids and labels.

## Method (unchanged)
Exact Nigam–Jennings step solution, piecewise-linear input, internal step 0.001 s,
record × 386.4 in/s² (g → in/s²), Sv = ω·max|u|. No smoothing or scaling is applied;
comparison with `Figure 18.png` is visual only.
