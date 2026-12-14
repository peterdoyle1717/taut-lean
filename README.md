# Taut fillings in Lean

A formalization of Doyle, Ellison and Wang, *Taut fillings*: tetrahedral (filling) volume adds
under almost-disjoint union and taut fillings split, over `ℤ` and `ℚ`; and a taut filling of a
simplicial 2-sphere is a clean, flag 3-complex with a clean shelling that may start at any tetrahedron.

## Main theorems

All in namespace `Taut`:

- `Zvol_add_of_almost_disjoint_full`: `Zvol (X + Y) = Zvol X + Zvol Y` for `n`-cycles `X`, `Y` (`n ≥ 1`) sharing at most `n + 1` vertices (paper, Theorem 1).
- `IsTaut.splits_full`: for `n ≥ 2`, every taut filling of such `X + Y` splits into taut fillings of `X` and `Y` (Theorem 1).
- `Qvol_add_of_almost_disjoint_full`, `IsQTaut.splits_full`: the same over `ℚ` (Corollary 1).
- `taut_filling_is_simplicialChain`: a taut filling of a 2-sphere has coefficients in `{-1, 0, 1}` (Theorem 2).
- `taut_filling_is_clean3Complex`: its support is a clean 3-complex (Theorem 2).
- `taut_filling_is_anyrootedStickerball`: its support has a clean shelling with boundary the sphere, starting at any tetrahedron (Theorem 3).
- `taut_filling_is_flagComplex`: its support is a flag complex (Theorem 4).

That such a shellable complex is a topological 3-ball is the standard PL fact (Danaraj and Klee), not formalized here.

## Trust base

Only `propext`, `Classical.choice` and `Quot.sound`; no `native_decide`.

## Build

Lean 4.29.1 with Mathlib v4.29.1:

    lake exe cache get
    lake build

## Acknowledgments

The Lean formalization was supported by grants from Anthropic and OpenAI. Across this research program we worked
with Claude, GPT, DeepSeek, and GLM.

References are in [REFERENCES.md](REFERENCES.md).
