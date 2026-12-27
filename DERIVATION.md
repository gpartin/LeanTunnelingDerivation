# Derivation plan

The action lock is V40.5, also named FlatV37. It evolves native complex C3
Psi and chi using the directed C19 exterior-area and chi spring bonds and a
synchronous centered update. The constants are chi0 = kappa = 19 and B = 1.
The controlling framework and JSON lock have SHA-256 digests
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42b4a61cb33` and
`aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.

## Source discovery and reuse

- Import C19Core at `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7` for its
  unrestricted two-field update and matter-phase charge. The regional charge
  law can distinguish transmitted current from amplitude leaking into a region.
- LeanGravityDerivation `52589ede1eba48c1dfff09ede11b4b1c09073dc7`,
  `LeanEinstein.Stage2.body_histories`, gives exact live inhomogeneous occupied
  backgrounds with a common chi rotation and local Psi rotation rates. The
  theorem cannot justify an unchanged homogeneous tangent at interfaces.
- LeanEhrenfestDerivation `8b64ef6d1ae76ebd04482969c3f6ae8ee760d26b`,
  `Ehrenfest.occupied_packet_matter` and `occupied_packet_regulator`, treats a
  uniform nonzero-energy rotating chi reference with zero ambient Psi. Its
  transverse tangent cannot simply be substituted on aligned occupied data.
- LeanSchrodingerDerivation `b762a60ce032cb302d7a5471564e4baf21ba030a`
  provides the free spectral packet and historical potential identities. Those
  identities do not derive the live inhomogeneous recurrence.
- LeanKleinGordonDerivation `b03e6290924fca37420e223d4c5e545bdf0be03c`,
  [Localization](https://github.com/gpartin/LeanKleinGordonDerivation/tree/b03e6290924fca37420e223d4c5e545bdf0be03c/Localization),
  provides rotating profile equations and spatial tail bounds. Its finite patch
  uses the Combes–Thomas estimate formalized by Michel Hua. A tail bound on
  that exterior does not supply a second propagating lead or a measured flux
  through a finite strip. This project uses transfer recurrences to address
  that separate question.

## Verified chain and remaining implication

1. `Native` derives both planar rows, including the factor 12 from the
   directed C19 geometry. `Tangent` retains the full cubic matter remainder
   and quadratic reciprocal regulator response for this probe-only launch.
2. `Transfer`, `Decay`, `VariableStrip`, `MeasuredCurrent`, `Scattering` and
   `Hyperbolic` prove the scalar transmission coefficient, bounds for equal
   and variable rows, its exact directed phase-current interpretation, and
   matching to the two leads. The hyperbolic form is a finite-grid identity.
   `ProfileTransfer` applies the recurrence to the actual, possibly varying
   row coefficients of any admitted native harmonic profile. Its normalization
   scales the readout only.
3. `Background` supplies distinct homogeneous bulk references with an allowed
   and a forbidden band at the same matter frequency. `Harmonic`, `Barrier`,
   `SpatialUniqueness` and `OutgoingLead` check the full reciprocal profile
   constraints, the flat-plateau test, and the exact outgoing-lead obstruction.
4. Open: exhibit a joined history, or a controlled weak-probe limit on an
   independently derived barrier, with nonzero transmitted current. A wave
   with asymptotic lead behavior is a different boundary problem from an
   exact homogeneous shift on two planes. An internal material detection
   theorem and a fixed-scale continuum limit also need independent bounds.

The proof uses only the initial data and the unmodified native update. It does
not use a numerical trajectory, inserted potential, held chi, artificial
damping, runtime projection, or independent boundary source. An analytic
scattering calculation may first be certified as a conditional implication.
It proves native tunneling only when its hypotheses are discharged on the
same admissible preparation. A finite or infinitesimal witness makes no
claim about a physical electron, a detector's detection statistics, or a
continuum tunneling coefficient without a matching limit.
