# Formalization of Bourgain's circular maximal theorem and Stein's spherical maximal theorem

This is a Lean 4 formalization of Bourgain's circular maximal theorem and Stein's spherical maximal theorem. The result concerns the sharp range of Lp boundedness of spherical maximal functions in Euclidean space and was first proved by Stein in dimensions three and greater. The much more subtle two-dimensional theorem was first proved by Bourgain. The proof of Bourgain's theorem in this formalization is via Mockenhaupt-Seeger-Sogge's classical argument via a local smoothing estimate for the wave equation.

## Main theorems

**Spherical maximal theorem.** ($d \ge 3$: Stein, $d = 2$: Bourgain)

For every $d \ge 2$ and $p > d / (d - 1)$, there is a constant $C$ such that, if $f$ is complex-valued and a.e. measurable with finite $L^p(\mathbb{R}^d)$ norm, then the positive-radius spherical maximal function $M f$ is also a.e. measurable with finite $L^p(\mathbb{R}^d)$ norm and satisfies $\lVert M f \rVert_p \le C \lVert f \rVert_p$. Here $M f(x)$ is the supremum, over $t > 0$, of the modulus of the normalized spherical average of $f$ on the sphere of radius $t$ centered at $x$. The $d = 2$ case is Bourgain's theorem and the $d \ge 3$ case is Stein's theorem.

Lean: `Spherical.eLpNorm_sphericalMaximal_le`

**Sharpness of the spherical maximal theorem** (Stein's example).

For every $d \ge 2$, $0 < p \le d / (d - 1)$, and every $C > 0$, there is a complex-valued a.e. measurable function $f$ with positive $L^p(\mathbb{R}^d)$ norm such that its positive-radius spherical maximal function satisfies $\lVert M f \rVert_p \ge C \lVert f \rVert_p$. In other words, no finite uniform strong $L^p$ estimate holds at or below the critical exponent.

Lean: `Spherical.eLpNorm_sphericalMaximal_ge_of_le_criticalExponent`

## References

1. E. M. Stein, ["Maximal functions: spherical means"](https://doi.org/10.1073/pnas.73.7.2174), *Proceedings of the National Academy of Sciences* **73** (1976), no. 7, 2174-2175.
2. J. Bourgain, ["Averages in the plane over convex curves and maximal operators"](https://doi.org/10.1007/BF02792533), *Journal d'Analyse Mathématique* **47** (1986), 69-85.
3. G. Mockenhaupt, A. Seeger, and C. D. Sogge, ["Wave front sets, local smoothing and Bourgain's circular maximal theorem"](https://doi.org/10.2307/2946549), *Annals of Mathematics* (2) **136** (1992), no. 1, 207-218.
4. E. M. Stein, ["Problems in harmonic analysis related to curvature and oscillatory integrals"](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1986.1/ICM1986.1.ocr.pdf), in *Proceedings of the International Congress of Mathematicians, Berkeley 1986*, vol. 1, American Mathematical Society, 1987, pp. 196-221.

## Wrapper provenance

This repository is a wrapper around the main [lean-spherical repository](https://github.com/roos-j/lean-spherical), created for the purpose of submitting to [Palomar](https://palomar-registry.org/). It is pinned at [revision `58001c8920b47d14a6f5a7959395788d8fc26843`](https://github.com/roos-j/lean-spherical/commit/58001c8920b47d14a6f5a7959395788d8fc26843). The formalized declarations are in [`LeanSpherical/Theorems.lean`](https://github.com/roos-j/lean-spherical/blob/58001c8920b47d14a6f5a7959395788d8fc26843/LeanSpherical/Theorems.lean).

This wrapper was generated predominantly by Codex.
