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
