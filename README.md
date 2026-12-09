# Taut fillings in Lean

A Lean 4 + Mathlib formalization of Peter Doyle, Matthew Ellison and Zili Wang, *Taut fillings*.

The development proves additivity of filling volume and splitting of taut fillings in dimensions
n ≥ 2, over an infinite vertex type, together with the corresponding results for rational
fillings. For a taut filling of a simplicial 2-sphere, it proves simpliciality, clean shellability
starting at any tetrahedron, and the flag-complex property. The standard PL-topology implication
from these shellings to a 3-ball (Danaraj and Klee, Proposition 1.2) is not formalized.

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

- Gopal Danaraj and Victor Klee. [*Shellings of spheres and polytopes*](https://doi.org/10.1215/S0012-7094-74-04150-7).
  *Duke Mathematical Journal* **41** (1974), 443–451.

- Leonardo de Moura and Sebastian Ullrich. [*The Lean 4 theorem prover and programming language*](https://doi.org/10.1007/978-3-030-79876-5_37).
  CADE-28, 2021, 625–635.

- The mathlib Community. [*The Lean mathematical library*](https://doi.org/10.1145/3372885.3373824).
  Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs, 2020, 367–381.
