# Taut fillings in Lean

A Lean 4 + Mathlib formalization of Peter Doyle, Matthew Ellison and Zili Wang, "Taut fillings". The Lean proves Theorem 1, that tetrahedral volume adds under almost-disjoint union and
that taut fillings split for n ≥ 2, for an infinite vertex type (`Zvol_add_of_almost_disjoint_full`,
`IsTaut.splits_full`), and its corollary for rational fillings (`Qvol_add_of_almost_disjoint_full`, `IsQTaut.splits_full`). For a taut filling M of a
simplicial 2-sphere σ it proves Theorem 2 as a shelling theorem: M has coefficients ±1 and its support is a clean
3-complex with a clean shelling whose boundary is σ (`taut_filling_is_simplicialChain`,
`taut_filling_is_clean3Complex`, `taut_filling_is_stickerball`). It proves Theorem 3 in the same form: the
shelling may start at any tetrahedron (`taut_filling_is_anyrootedStickerball`, `theorem3_clean`). It also proves
Theorem 4, that the support is a flag complex (`taut_filling_is_flagComplex`). The Lean proves that the filling is
shellable; a shellable complex of this kind is a 3-ball by the standard fact from PL topology, which is not
formalized. Every endpoint rests on the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

Build (Lean `v4.29.1`, Mathlib `v4.29.1`):

    cd lean
    lake exe cache get
    lake build
