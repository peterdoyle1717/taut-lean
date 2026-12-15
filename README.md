# Taut fillings

Sleator, Tarjan, and Thurston asked how many tetrahedra are needed to fill a triangulated 2-sphere with a triangulated 3-ball. Doyle, Ellison, and Wang show that this minimum, `tetvol`, equals `Zvol`, the least ℓ₁ norm of an integral chain filling the sphere. Every minimizing filling gives a clean, shellable, flag triangulation of the ball.

For `n ≥ 1`, integral filling volume `Zvol` and rational filling volume `Qvol` both add under almost-disjoint union, where the two `n`-cycles share at most `n + 1` vertices. For `n ≥ 2`, every minimizing integral or rational filling of their sum splits into minimizing fillings of the two cycles.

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

The Lean formalization used AI assistance and was supported by grants from Anthropic and OpenAI.

## References

- Gopal Danaraj and Victor Klee.
  [*Shellings of spheres and polytopes*](https://doi.org/10.1215/S0012-7094-74-04150-7).
  *Duke Mathematical Journal* **41** (1974), 443–451. DOI [10.1215/S0012-7094-74-04150-7](https://doi.org/10.1215/S0012-7094-74-04150-7).

- Peter Doyle, Matthew Ellison and Zili Wang.
  [*Filling a triangulation of the 2-sphere*](https://arxiv.org/abs/2303.10773).
  [arXiv:2303.10773](https://arxiv.org/abs/2303.10773), 2023; v3, 2025.

- Peter Doyle, Matthew Ellison and Zili Wang.
  [*Taut fillings*](https://arxiv.org/abs/2505.09736).
  [arXiv:2505.09736](https://arxiv.org/abs/2505.09736), 2025; v3, 2026.

- Matthew Ellison.
  [*Lower bounds and integrality gaps in simplicial decomposition*](https://arxiv.org/abs/2404.01279).
  [arXiv:2404.01279](https://arxiv.org/abs/2404.01279), 2024.

- Claire Mathieu and William Thurston.
  [*Rotation distance using flows*](https://arxiv.org/abs/2409.17905).
  1992; [arXiv:2409.17905](https://arxiv.org/abs/2409.17905), 2024.

- Lionel Pournin.
  [*The diameter of associahedra*](https://doi.org/10.1016/j.aim.2014.02.035).
  *Advances in Mathematics* **259** (2014), 13–42. DOI [10.1016/j.aim.2014.02.035](https://doi.org/10.1016/j.aim.2014.02.035); [arXiv:1207.6296](https://arxiv.org/abs/1207.6296).

- Lionel Pournin and Zili Wang.
  [*Strong convexity in flip-graphs*](https://arxiv.org/abs/2106.08012).
  [arXiv:2106.08012](https://arxiv.org/abs/2106.08012), 2021; v3, 2026.

- Daniel D. Sleator, Robert E. Tarjan and William P. Thurston.
  [*Rotation distance, triangulations, and hyperbolic geometry*](https://doi.org/10.1145/12130.12143).
  Proceedings of the Eighteenth Annual ACM Symposium on Theory of Computing (STOC ’86), 1986, 122–135. DOI [10.1145/12130.12143](https://doi.org/10.1145/12130.12143).

- Daniel D. Sleator, Robert E. Tarjan and William P. Thurston.
  [*Rotation distance, triangulations, and hyperbolic geometry*](https://doi.org/10.1090/S0894-0347-1988-0928904-4).
  *Journal of the American Mathematical Society* **1** (1988), 647–681. DOI [10.1090/S0894-0347-1988-0928904-4](https://doi.org/10.1090/S0894-0347-1988-0928904-4).

- William P. Thurston.
  [*Shapes of polyhedra and triangulations of the sphere*](https://doi.org/10.2140/gtm.1998.1.511).
  *Geometry & Topology Monographs* **1** (1998), 511–549. DOI [10.2140/gtm.1998.1.511](https://doi.org/10.2140/gtm.1998.1.511); [arXiv:math/9801088](https://arxiv.org/abs/math/9801088).

- Zili Wang.
  [*Flip distance and triangulations of a polyhedron*](https://doi.org/10.1002/jgt.23096).
  *Journal of Graph Theory* **106** (2024), 676–685. DOI [10.1002/jgt.23096](https://doi.org/10.1002/jgt.23096); [arXiv:2205.11623](https://arxiv.org/abs/2205.11623).

- Hassler Whitney.
  [*A theorem on graphs*](https://doi.org/10.2307/1968197).
  *Annals of Mathematics* **32** (1931), 378–390. DOI [10.2307/1968197](https://doi.org/10.2307/1968197).

- Leonardo de Moura and Sebastian Ullrich.
  [*The Lean 4 theorem prover and programming language*](https://doi.org/10.1007/978-3-030-79876-5_37).
  Automated Deduction – CADE 28, Springer, 2021, 625–635. DOI [10.1007/978-3-030-79876-5_37](https://doi.org/10.1007/978-3-030-79876-5_37).

- The mathlib Community.
  [*The Lean mathematical library*](https://doi.org/10.1145/3372885.3373824).
  Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs (CPP 2020), 367–381. DOI [10.1145/3372885.3373824](https://doi.org/10.1145/3372885.3373824).
