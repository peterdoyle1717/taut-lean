import Taut.Pseudomanifold

/-!
# Regression tests for the link conditions

Each link condition is checked on a complex it must reject and on complexes it must accept, so that a
definition which holds vacuously, or rejects too much, fails the build.  The vertex-link test guards
against the defect repaired on 2026-12-05: `vertexLinkGraph` once joined `v` to every vertex of its
own link, which made `VertexLinkConnected` true of every complex.
-/

namespace Taut

/-- A set closed under adjacency cannot be left by a walk. -/
lemma not_reachable_of_adj_closed {V : Type*} {G : SimpleGraph V} (S : Set V)
    (hS : ∀ a b, G.Adj a b → a ∈ S → b ∈ S) {x y : V} (hx : x ∈ S) (hy : y ∉ S) :
    ¬ G.Reachable x y := by
  rintro ⟨p⟩
  have key : ∀ {a b : V} (q : G.Walk a b), a ∈ S → b ∈ S := by
    intro a b q
    induction q with
    | nil => exact id
    | cons hadj _ ih => exact fun ha => ih (hS _ _ hadj ha)
  exact hy (key p hx)

/-! ## Vertex links -/

/-- Two tetrahedra meeting only at the vertex `0`: a pinch. -/
def pinchAtVertex : Finset (Finset ℕ) := {{0, 1, 2, 3}, {0, 4, 5, 6}}

/-- **The pinch is not vertex-link connected**: in the link of `0`, the triangle `123` and the
triangle `456` are not joined. -/
theorem not_vertexLinkConnected_pinchAtVertex : ¬ VertexLinkConnected pinchAtVertex := by
  intro h
  have h1 : (1 : ℕ) ∈ vertexLinkVerts pinchAtVertex 0 := by decide
  have h4 : (4 : ℕ) ∈ vertexLinkVerts pinchAtVertex 0 := by decide
  refine not_reachable_of_adj_closed (G := vertexLinkGraph pinchAtVertex 0)
    {w | w ∈ ({1, 2, 3} : Finset ℕ)} ?_ (by decide) (by decide) (h 0 1 h1 4 h4)
  rintro a b ⟨_, ha0, hb0, t, ht, hsub⟩ ha
  have hat : a ∈ t := hsub (by simp)
  have hbt : b ∈ t := hsub (by simp)
  simp only [pinchAtVertex, Finset.mem_insert, Finset.mem_singleton] at ht
  simp only [Set.mem_setOf_eq, Finset.mem_insert, Finset.mem_singleton] at ha ⊢
  rcases ht with rfl | rfl <;>
    simp only [Finset.mem_insert, Finset.mem_singleton] at hat hbt <;> omega

theorem not_clean3Complex_pinchAtVertex : ¬ Clean3Complex pinchAtVertex :=
  fun h => not_vertexLinkConnected_pinchAtVertex h.2.2.2

/-- The vertex pinch passes the edge-link test, so it is the vertex-link condition
alone that rejects it. -/
theorem edgeLinkConnected_pinchAtVertex : EdgeLinkConnected pinchAtVertex := by
  show EdgeLinkConnected (insert {0, 1, 2, 3} {{0, 4, 5, 6}})
  refine edgeLinkConnected_insert (by decide) (edgeLinkConnected_singleton (by decide)) ?_
  have hall : ∀ e ∈ ({0, 1, 2, 3} : Finset ℕ).powerset, e.card = 2 →
      edgeLinkVerts ({{0, 4, 5, 6}} : Finset (Finset ℕ)) e = ∅ ∨
      ((({0, 1, 2, 3} : Finset ℕ) \ e) ∩
        edgeLinkVerts ({{0, 4, 5, 6}} : Finset (Finset ℕ)) e).Nonempty := by decide
  exact fun e he hc => hall e (Finset.mem_powerset.mpr he) hc

/-- `VertexLinkConnected` is a genuine restriction. -/
theorem vertexLinkConnected_not_vacuous :
    ¬ ∀ τ : Finset (Finset ℕ), VertexLinkConnected τ :=
  fun h => not_vertexLinkConnected_pinchAtVertex (h _)

/-- One tetrahedron is a clean 3-complex. -/
theorem clean3Complex_oneTet : Clean3Complex ({{0, 1, 2, 3}} : Finset (Finset ℕ)) :=
  clean3Complex_singleton (by decide)

/-- Two tetrahedra sharing the face `012` form a clean 3-complex, so the conditions are not too
strong. -/
theorem clean3Complex_twoTets_shareFace :
    Clean3Complex ({{0, 1, 2, 4}, {0, 1, 2, 3}} : Finset (Finset ℕ)) := by
  refine clean3Complex_insert (by decide) (by decide) clean3Complex_oneTet ?_ ?_ ?_
  · intro f _ _
    exact (Finset.card_filter_le _ _).trans (by decide)
  · have hall : ∀ e ∈ ({0, 1, 2, 4} : Finset ℕ).powerset, e.card = 2 →
        edgeLinkVerts ({{0, 1, 2, 3}} : Finset (Finset ℕ)) e = ∅ ∨
        ((({0, 1, 2, 4} : Finset ℕ) \ e) ∩
          edgeLinkVerts ({{0, 1, 2, 3}} : Finset (Finset ℕ)) e).Nonempty := by decide
    exact fun e he hc => hall e (Finset.mem_powerset.mpr he) hc
  · decide

/-! ## Edge links -/

/-- Two tetrahedra meeting only along the edge `01`. -/
def pinchAtEdge : Finset (Finset ℕ) := {{0, 1, 2, 3}, {0, 1, 4, 5}}

/-- **The edge pinch is not edge-link connected**: in the link of `01`, the apexes `2` and `4` are
not joined. -/
theorem not_edgeLinkConnected_pinchAtEdge : ¬ EdgeLinkConnected pinchAtEdge := by
  intro h
  have h2 : (2 : ℕ) ∈ edgeLinkVerts pinchAtEdge {0, 1} := by decide
  have h4 : (4 : ℕ) ∈ edgeLinkVerts pinchAtEdge {0, 1} := by decide
  refine not_reachable_of_adj_closed (G := edgeLinkGraph pinchAtEdge {0, 1})
    {w | w ∈ ({0, 1, 2, 3} : Finset ℕ)} ?_ (by decide) (by decide) (h {0, 1} (by decide) 2 h2 4 h4)
  rintro a b ⟨_, hT⟩ ha
  simp only [Set.mem_setOf_eq] at ha ⊢
  have hbT : b ∈ insert a (insert b ({0, 1} : Finset ℕ)) := by simp
  simp only [pinchAtEdge, Finset.mem_insert, Finset.mem_singleton] at hT
  rcases hT with hT | hT
  · rw [hT] at hbT; exact hbT
  · -- `a` would lie in both tetrahedra, hence in the edge, and the "tetrahedron" would have 3 vertices
    exfalso
    have haT : a ∈ insert a (insert b ({0, 1} : Finset ℕ)) := by simp
    rw [hT] at haT
    have ha01 : a = 0 ∨ a = 1 := by
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha haT; omega
    have hcard : (insert a (insert b ({0, 1} : Finset ℕ))).card ≤ 3 := by
      rw [Finset.insert_eq_of_mem (by rcases ha01 with rfl | rfl <;> simp)]
      exact (Finset.card_insert_le _ _).trans (by decide)
    rw [hT] at hcard
    exact absurd hcard (by decide)

/-- The edge pinch passes the vertex-link test, so it is the edge-link condition
alone that rejects it. -/
theorem vertexLinkConnected_pinchAtEdge : VertexLinkConnected pinchAtEdge := by
  show VertexLinkConnected (insert {0, 1, 2, 3} {{0, 1, 4, 5}})
  refine vertexLinkConnected_insert (vertexLinkConnected_singleton _) ?_
  decide

theorem not_clean3Complex_pinchAtEdge : ¬ Clean3Complex pinchAtEdge :=
  fun h => not_edgeLinkConnected_pinchAtEdge h.2.2.1

theorem edgeLinkConnected_not_vacuous :
    ¬ ∀ τ : Finset (Finset ℕ), EdgeLinkConnected τ :=
  fun h => not_edgeLinkConnected_pinchAtEdge (h _)

end Taut
