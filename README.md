# Taut fillings in Lean

A Lean 4 + Mathlib formalization of Peter Doyle, Matthew Ellison and Zili Wang, *Taut fillings*.

The development proves additivity of filling volume and splitting of taut fillings in dimensions
n ≥ 2, over an infinite vertex type, together with the corresponding results for rational
fillings. For a taut filling of a simplicial 2-sphere, it proves simpliciality, clean shellability
starting at any tetrahedron, and the flag-complex property. The standard PL-topology implication
from these shellings to a topological 3-ball is not formalized.

The main endpoints depend only on Lean's standard axioms: `propext`, `Classical.choice` and `Quot.sound`.

## Build

Requires Lean and Mathlib `v4.29.1`.

```sh
cd lean
lake exe cache get
lake build
```

## Acknowledgments

This work was supported by grants from Anthropic and OpenAI.

## References

- Peter Doyle, Matthew Ellison and Zili Wang. [*Taut fillings*](https://arxiv.org/abs/2505.09736).
  arXiv:2505.09736, 2025; revised July 10, 2026.

- Peter Doyle, Matthew Ellison and Zili Wang. [*Filling a triangulation of the 2-sphere*](https://arxiv.org/abs/2303.10773).
  arXiv:2303.10773, 2023; revised 2025.

- Matthew Ellison. [*Lower bounds and integrality gaps in simplicial decomposition*](https://arxiv.org/abs/2404.01279).
  arXiv:2404.01279, 2024.

- Claire Mathieu and William Thurston. [*Rotation distance using flows*](https://arxiv.org/abs/2409.17905).
  Manuscript, 1992; posted as arXiv:2409.17905 in 2024.

- Lionel Pournin. [*The diameter of associahedra*](https://doi.org/10.1016/j.aim.2014.02.035).
  *Advances in Mathematics* **259** (2014), 13–42.

- Lionel Pournin and Zili Wang. [*Strong convexity in flip-graphs*](https://arxiv.org/abs/2106.08012).
  arXiv:2106.08012, 2021.

- Daniel D. Sleator, Robert E. Tarjan and William P. Thurston.
  [*Rotation distance, triangulations, and hyperbolic geometry*](https://doi.org/10.1145/12130.12143).
  Proceedings of the 18th Annual ACM Symposium on Theory of Computing, 1986.

- Daniel D. Sleator, Robert E. Tarjan and William P. Thurston.
  [*Rotation distance, triangulations, and hyperbolic geometry*](https://doi.org/10.2307/1990951).
  *Journal of the American Mathematical Society* **1** (1988), 647–681.

- William P. Thurston. [*Shapes of polyhedra and triangulations of the sphere*](https://arxiv.org/abs/math/9801088).
  arXiv:math/9801088, 1998.

- Zili Wang. [*Flip distance and triangulations of a polyhedron*](https://doi.org/10.1002/jgt.23096).
  *Journal of Graph Theory* **106** (2024), 676–685.

- Hassler Whitney. [*A theorem on graphs*](https://doi.org/10.2307/1968197).
  *Annals of Mathematics* **32** (1931), 378–390.

- Leonardo de Moura and Sebastian Ullrich. [*The Lean 4 theorem prover and programming language*](https://doi.org/10.1007/978-3-030-79876-5_37).
  CADE-28, 2021, 625–635.

- The mathlib Community. [*The Lean mathematical library*](https://doi.org/10.1145/3372885.3373824).
  Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs, 2020, 367–381.
