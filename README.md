# Matter-wave transmission through a finite barrier

This Lean project starts from the unchanged V40.5 action in C19Core. The
research question is whether its coupled fields admit a finite barrier with a
propagating incident mode, an evanescent interior, and a nonzero transmitted
material current that decreases exponentially with barrier width.

The project proves the finite-strip transmission law and its width-dependent
bounds, derives the planar equations and their current from the native action,
and tests whether a static harmonic solution can realize the strip. The exact
homogeneous-lead construction fails in the nonvanishing static axial sector.
A positive transmission witness on one freely evolving coupled history is
still open.

See [the derivation](DERIVATION.md) and [the red-team review](RED_TEAM.md).

## Research preprint

[Finite-Strip Transmission and a Static Barrier Obstruction from a Two-Field C19 Lattice Action](paper/C19Tunneling-paper.pdf), Greg D. Partin (December 27, 2026; version 1.0).

- [Published version DOI: 10.5281/zenodo.25693843](https://doi.org/10.5281/zenodo.25693843) and [stable concept DOI](https://doi.org/10.5281/zenodo.25693842)
- [Manuscript and citation information](paper/README.md)
- [Accepted LeanPool PR #1665](https://github.com/LeanPool/lean-pool/pull/1665) and [verified project card](https://github.com/LeanPool/lean-pool/blob/b3398b64a8042b00b918d91b5af19e2435284a25/LeanPool/projects/c19-tunneling.yaml)
- [Exact accepted owner proof snapshot](https://github.com/gpartin/LeanTunnelingDerivation/tree/f4425ea289a7f7da5fcffb7d2e9f9586c9a7c826)

The manuscript is CC BY-NC-ND 4.0; Lean code remains MIT. Cite the exact source commit or versioned paper DOI used.

## Verify

```sh
lake exe cache get
python verify.py
```

The public manifest pins Lean 4.36.0, C19Core
`c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`, and Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The verifier compiles all owner
modules and audits every production declaration against the standard Lean
foundations.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
