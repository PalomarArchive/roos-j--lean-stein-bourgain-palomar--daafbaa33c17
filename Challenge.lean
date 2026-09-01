/-
Copyright (c) 2026 Joris Roos. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
This file was created with assistance by Codex.
-/

import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLog
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Function.LpSeminorm.Defs
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Topology.MetricSpace.CoveringNumbers

/-!
# Spherical maximal theorems

This is the small, independently auditable statement surface for exactly two
results from the substantive `lean-spherical` formalization:

* `Spherical.eLpNorm_sphericalMaximal_le` is the strong `L^p` bound for the
  spherical maximal function.  It is Bourgain's circular maximal theorem when
  `d = 2` and Stein's spherical maximal theorem when `d >= 3`.
* `Spherical.eLpNorm_sphericalMaximal_ge_of_le_criticalExponent` is the
  matching sharpness assertion at and below the critical exponent.

The statement-level definitions below are definitionally faithful copies of the
ones in `LeanSpherical/Definitions.lean` at source revision
`58001c8920b47d14a6f5a7959395788d8fc26843`.  They use the normalized surface
measure of the unit sphere and take the supremum over positive radii.

Sources:

* E. M. Stein, "Maximal functions: spherical means," *Proceedings of the
  National Academy of Sciences* **73** (1976), no. 7, 2174-2175,
  doi:10.1073/pnas.73.7.2174.
* J. Bourgain, "Averages in the plane over convex curves and maximal
  operators," *Journal d'Analyse Mathématique* **47** (1986), 69-85,
  doi:10.1007/BF02792533.
* E. M. Stein, "Problems in harmonic analysis related to curvature and
  oscillatory integrals," in *Proceedings of the International Congress of
  Mathematicians, Berkeley 1986*, vol. 1, American Mathematical Society, 1987,
  pp. 196-221.  Theorem 1 and its following remark give the combined range and
  sharpness statement.

The first declaration combines the higher-dimensional theorem of Stein with
Bourgain's planar theorem.  The second declaration records the sharp threshold
for the same formal maximal operator.  No result about restricted, lacunary, or
fractal dilation sets is included in this Challenge.
-/

namespace Spherical

open Filter MeasureTheory Set Topology ENNReal
open scoped Spherical ENNReal NNReal Topology

noncomputable section

/- `d`-dimensional real Euclidean space. -/
scoped notation "ℝ^" d:arg => EuclideanSpace ℝ (Fin d)

/-- Normalized surface measure on the Euclidean unit sphere. -/
def unitSphereMeasure (d : ℕ) : Measure (Metric.sphere (0 : ℝ^d) 1) := by
  let μ : Measure (Metric.sphere (0 : ℝ^d) 1) := volume.toSphere
  exact (μ univ)⁻¹ • μ

/-- Spherical average of `f` centered at `x` with radius `t`.

**Implementation note:** This implementation uses the Bochner integral in Lean which
assigns the junk value `0` when the integrand is not integrable. This is of no consequence
to the mathematical faithfulness of this formalization.
-/
def sphericalAverage {d : ℕ} (t : ℝ) (f : ℝ^d → ℂ) (x : ℝ^d) : ℂ :=
  ∫ y, f (x + t • (y : ℝ^d)) ∂(unitSphereMeasure d)

/-- The spherical maximal function restricted to a set of radii `E`. -/
def restrictedSphericalMaximal {d : ℕ} (E : Set ℝ) (f : ℝ^d → ℂ) (x : ℝ^d) : ENNReal :=
  ⨆ t ∈ E ∩ Ioi 0, ENNReal.ofReal ‖sphericalAverage t f x‖

@[inherit_doc restrictedSphericalMaximal]
abbrev M {d : ℕ} (E : Set ℝ) (f : ℝ^d → ℂ) (x : ℝ^d) : ENNReal :=
  restrictedSphericalMaximal E f x

/-- **The spherical maximal theorem.** (`d >= 3`: Stein, `d = 2`: Bourgain)

For every `d >= 2` and `p > d / (d - 1)`, there is a constant `C` such that
if  `f` is complex-valued and a.e. measurable with finite `L^p(R^d)` norm,
then the positive-radius spherical maximal
function `M f` is also a.e. measurable with finite `L^p(R^d)` norm and satisfies
`||M f||_p <= C ||f||_p`. Here `M f(x)` is
the supremum, over `t > 0`, of the modulus of the normalized spherical average
of `f` on the sphere of radius `t` centered at `x`. The `d = 2` case is
Bourgain's theorem and the `d >= 3` case is Stein's theorem. -/
theorem eLpNorm_sphericalMaximal_le {d : ℕ} {p : ENNReal} (hd : 2 ≤ d)
    (hp : (d : ENNReal) / (d - 1) < p) :
    ∃ C : ℝ, ∀ f : (ℝ^d) → ℂ, MemLp f p volume → MemLp (M (Ioi (0 : ℝ)) f) p volume ∧
      eLpNorm (M (Ioi (0 : ℝ)) f) p volume ≤ (ENNReal.ofReal C) * eLpNorm f p volume := by
  sorry

/-- **Sharpness of the spherical maximal theorem** (Stein's example).

For every `d >= 2`, `0 < p <= d / (d - 1)`, and every `C > 0`, there is a
complex-valued a.e. measurable function `f` with positive `L^p(R^d)` norm such that its
positive-radius spherical maximal function satisfies `||M f||_p >= C ||f||_p`.
In other words, no finite uniform strong `L^p` estimate holds at or below the critical
exponent. -/
theorem eLpNorm_sphericalMaximal_ge_of_le_criticalExponent {d : ℕ} {p : ℝ≥0∞}
    (hd : 2 ≤ d) (hp0 : 0 < p) (hp : p ≤ (d : ENNReal) / (d - 1)) :
    ∀ C : ℝ, ∃ f : (ℝ^d) → ℂ, MemLp f p volume ∧ 0 < eLpNorm f p volume ∧
      eLpNorm (M (Ioi (0 : ℝ)) f) p volume ≥ (ENNReal.ofReal C) * eLpNorm f p volume := by
  sorry

end

end Spherical
