import LeanTunnelingDerivation

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanTunnelingDerivation mod then
      logInfo m!"TUNNELING_AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "TUNNELING_ENVIRONMENT_AUDIT_PASS"

#check LeanEinstein.Stage1.InfiniteDynamics.next_step
#check LeanGauge.Matter.continuity
#check Tunneling.native_planar_variation
#print axioms Tunneling.transmission_pow_bounds
#print axioms Tunneling.row_transmission_bound
#print axioms Tunneling.native_regulator_response
#print axioms Tunneling.no_exact_lead_splice

#print axioms Tunneling.IndependentStrip.transmission_chebyshev
#print axioms Tunneling.IndependentStrip.native_current_hyperbolic_from_chebyshev
#print axioms Tunneling.IndependentStrip.depth_jacobi_basis
#print axioms Tunneling.IndependentStrip.native_current_from_jacobi
#print axioms Tunneling.IndependentStrip.imported_pair_wronskian
#print axioms Tunneling.IndependentStrip.imported_strip_witness
