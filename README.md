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

## Accepted independent comparison

[LeanPool cleanup #1825](https://github.com/LeanPool/lean-pool/pull/1825) accepted the exact
[finite scalar strip comparison](https://github.com/LeanPool/lean-pool/blob/174604ded865ba82bccac6dccf348b375d045255/LeanPool/C19Tunneling/IndependentStrip.lean).
The incident-normalized native bond-current ratio follows the independently
evaluated Chebyshev strip expression; outgoing depth values match the
independent first/second-kind Jacobi basis and its boundary residual.
The independent Green identity gives the conserved oriented native scalar
bond current, with the explicit nonzero strip witness and transmission ratio
16/41. The hyperbolic transmission formula in the native current convention
is an existing result, not a separately new independent headline result.
The imported pair Wronskian is retained as a supporting owner lemma, not an
additional featured result of the accepted project card.
A freely evolving coupled native barrier witness remains open. The accepted
formalization is not physical or scientific peer-review validation.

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

The public manifest pins Lean 4.37.0, C19Core
`6e13055f085dd4d867eaabdab9ec70e44fb68b7c`, and Mathlib
`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The verifier compiles all owner
modules and audits every production declaration against the standard Lean
foundations.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
