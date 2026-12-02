---
title:  "Exponential separation through Schwarzian derivatives"
layout: post
mathjax: true
description: A Schwarzian test for exponential separation of self-conformal systems
---

## Three maps of the disc

<!-- recurring example: three polynomial maps of the unit disc -->
Consider the three polynomials

$$ \varphi_1(z) = \frac{z}{10}, \qquad \varphi_2(z) = \frac{z}{10} + \frac{z^2}{100}, \qquad \varphi_3(z) = \frac{z}{10} + \frac{iz^2}{100} + \frac{4}{5}. $$

Each of them maps the closed [unit disc](https://en.wikipedia.org/wiki/Unit_disk) into the open one, and on the closed disc their derivatives have modulus at most $$6/50$$, so each is a [contraction](https://en.wikipedia.org/wiki/Contraction_mapping) there. Like every [iterated function system](https://en.wikipedia.org/wiki/Iterated_function_system) of contractions, the triple has a unique nonempty [compact](https://en.wikipedia.org/wiki/Compact_space) set $$X$$ with $$X = \varphi_1(X) \cup \varphi_2(X) \cup \varphi_3(X)$$, a small [fractal](https://en.wikipedia.org/wiki/Fractal) made of three distorted copies of itself. The copies overlap: the origin is fixed by $$\varphi_1$$, so it lies in $$X$$, and since $$\varphi_2$$ fixes it too, the origin lies in both $$\varphi_1(X)$$ and $$\varphi_2(X)$$.

What is the [Hausdorff dimension](https://en.wikipedia.org/wiki/Hausdorff_dimension) of $$X$$? There is a natural upper bound, computed from the derivatives of the three maps alone, and overlaps can push the dimension strictly below it. The key to excluding such a drop is exponential separation: distinct compositions of $$n$$ of the maps should stay at least $$c^n$$ apart for some fixed $$c > 0$$, a condition on infinitely many pairs of compositions that is hard to check for non-linear maps.

The [Schwarzian derivatives](https://en.wikipedia.org/wiki/Schwarzian_derivative) of the three maps at the origin are $$0$$, $$-3/50$$, and $$3/50$$. Compared with a threshold computed from the contraction bound $$6/50$$ and the size of the Schwarzians on the disc, these three numbers are far apart, and that is enough. The system is exponentially separated, even when one of the two compositions may be moved by an arbitrary [Möbius transformation](https://en.wikipedia.org/wiki/M%C3%B6bius_transformation), and a theorem of Feng and Rapaport then shows that $$X$$ has exactly the expected dimension. That a few derivatives at a single point can certify a property of all compositions is the theme of [our recent paper](https://doi.org/10.48550/arXiv.2609.23743).

## Why separation is the crux

For an iterated function system of conformal maps, the Hausdorff dimension of the [attractor](https://en.wikipedia.org/wiki/Attractor) and the dimension of each natural measure on it have natural upper bounds: the conformality dimension for the set, and the ratio of [entropy](https://en.wikipedia.org/wiki/Entropy_(information_theory)) to [Lyapunov exponent](https://en.wikipedia.org/wiki/Lyapunov_exponent) for the measure, each capped at the ambient dimension. The bounds can be strict when the pieces overlap. The *dimension drop conjecture* asks whether this can happen without exact overlaps, that is, without two different compositions being the same map.

For [self-similar](https://en.wikipedia.org/wiki/Self-similarity) systems on the line, [Hochman (2014)](https://doi.org/10.4007/annals.2014.180.2.7) proved that exponential separation rules out a dimension drop, and it holds, for example, when the parameters are [algebraic](https://en.wikipedia.org/wiki/Algebraic_number) and there are no exact overlaps. It is strictly stronger than the absence of exact overlaps, as examples of [Baker (2021)](https://doi.org/10.1016/j.aim.2020.107548) and of [Bárány and Käenmäki (2021)](https://doi.org/10.1016/j.aim.2020.107549) show; see also [an earlier post]({% post_url blog/2020-12-03-super-exponential-condensation-without-exact-overlaps %}). For self-similar systems on the line the conjecture itself has now been proved by [Kittle and Kogler (2026+)](https://doi.org/10.48550/arXiv.2610.10511), and independently announced by [OpenAI (2026)](https://github.com/openai/math/blob/main/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/main.pdf).

Beyond self-similar systems, [Rapaport (2024+)](https://doi.org/10.48550/arXiv.2412.16753) proved that exponential separation prevents a dimension drop for analytic systems on the line, and [Feng and Rapaport (2026+)](https://doi.org/10.48550/arXiv.2608.17137) did the same for planar self-conformal systems, under non-degeneracy conditions recalled [below](#what-is-generic-and-what-is-open). Both theorems take exponential separation as a hypothesis. For self-similar systems an algebraic criterion makes verifying it routine; for non-linear analytic systems it is genuinely difficult.

Our approach tests exponential separation on two derivatives of the compositions, each blind to a group of maps: the pre-Schwarzian derivative, which cannot see post-composition by [similarities](https://en.wikipedia.org/wiki/Similarity_(geometry)), and the Schwarzian derivative, which cannot see post-composition by Möbius transformations. Comparing compositions through such a derivative turns an estimate of how close two maps can come into the question whether two holomorphic functions coincide, which the [identity theorem](https://en.wikipedia.org/wiki/Identity_theorem) settles from their derivatives at a single point.

Below we fix definitions, recall the dual system of Bárány, Kolossváry, and Troscheit, state the separation theorem with a criterion checkable at single points, explain why its proof runs best in the plane, and end with genericity, dimension, and open questions.

## Overlaps and exponential separation

Let $$\Omega \subset \mathbb{R}^d$$ be a bounded [domain](https://en.wikipedia.org/wiki/Domain_(mathematical_analysis)). A [conformal map](https://en.wikipedia.org/wiki/Conformal_map) is one whose derivative is at every point a positive multiple of an [orthogonal matrix](https://en.wikipedia.org/wiki/Orthogonal_matrix). In the plane, identified with $$\mathbb{C}$$, we use the [orientation-preserving](https://en.wikipedia.org/wiki/Orientation_(vector_space)) conformal maps, which are the [holomorphic](https://en.wikipedia.org/wiki/Holomorphic_function) maps with nonvanishing derivative, and on the line we also require the maps to be [real-analytic](https://en.wikipedia.org/wiki/Analytic_function). A *conformal iterated function system* $$\Phi = (\varphi_1, \ldots, \varphi_N)$$, $$N \ge 2$$, consists of conformal maps that send $$\overline{\Omega}$$ into $$\Omega$$, extend conformally to a neighborhood of $$\overline{\Omega}$$, and satisfy $$\lVert D\varphi_i \rVert < 1$$ on $$\overline{\Omega}$$. We write $$\lambda_{\max}$$ for the largest value of these norms. Its attractor $$X$$ is a *self-conformal set*, every [probability vector](https://en.wikipedia.org/wiki/Probability_vector) $$\mathbf{p}$$ defines a *self-conformal measure* $$\mu_{\mathbf{p}}$$ on $$X$$, and the upper bounds of [the previous section](#why-separation-is-the-crux) are the conformality dimension $$\dim_{\mathrm{conf}}(\Phi)$$ and $$H(\mathbf{p})/\chi(\mathbf{p})$$. For a word $$\mathtt{i} = i_1 \cdots i_n$$ write $$\varphi_{\mathtt{i}} = \varphi_{i_1} \circ \cdots \circ \varphi_{i_n}$$, and write $$\lVert h \rVert = \sup_{x \in \overline{\Omega}} \lvert h(x) \rvert$$.

{% include theorem.html no="1" theorem="Definition" %}
*A conformal iterated function system satisfies the* strong exponential separation condition *if there is $$c > 0$$ such that $$\lVert \varphi_{\mathtt{i}} - \varphi_{\mathtt{j}} \rVert \ge c^n$$ for every $$n$$ and all distinct words $$\mathtt{i}$$ and $$\mathtt{j}$$ of length $$n$$. It satisfies the condition* modulo Möbius maps *if even $$\lVert \varphi_{\mathtt{i}} - M \circ \varphi_{\mathtt{j}} \rVert \ge c^n$$ for all such words and every Möbius transformation $$M$$, the norm being infinite when $$M$$ has its pole on $$\varphi_{\mathtt{j}}(\overline{\Omega})$$.*

The finer condition cannot come from the way the pieces sit, as the [Cantor set](https://en.wikipedia.org/wiki/Cantor_set) shows. For its maps $$z/3$$ and $$z/3 + 2/3$$, a composition of $$n$$ maps is $$z \mapsto 3^{-n}z + t_{\mathtt{i}}$$, with translations $$t_{\mathtt{i}}$$ at least $$2 \cdot 3^{-n}$$ apart for distinct words, so the strong condition holds with $$c = 1/3$$. Yet a [translation](https://en.wikipedia.org/wiki/Translation_(geometry)), itself a Möbius transformation, carries $$\varphi_{\mathtt{j}}$$ exactly onto $$\varphi_{\mathtt{i}}$$, defeating the finer condition for every pair of words.

## A dual system that computes derivatives

To make exponential separation checkable on the line, [Bárány, Kolossváry, and Troscheit (2025+)](https://doi.org/10.48550/arXiv.2509.07888) attach to a word $$\mathtt{i} = i_1 \cdots i_n$$ of an analytic system the function

$$ \sum_{k=1}^{n} \biggl(\frac{\varphi_{i_k}''}{\varphi_{i_k}'} \circ f_{k-1}\biggr) f_{k-1}', \qquad f_{k-1} = \varphi_{i_{k-1}} \circ \cdots \circ \varphi_{i_1}, $$

with $$f_0$$ being the identity. It is the canonical projection of a *dual* iterated function system acting on a space of analytic functions, and they prove that if these projections differ for all distinct words of equal length, finite or infinite, then the system satisfies the strong exponential separation condition. Since reversing words permutes the words of each length, it does not matter that $$f_n$$ composes the maps in the opposite order to [Definition 1](#definition-1).

As they observe, the sum is the ratio $$f_n''/f_n'$$, the *pre-Schwarzian derivative* $$T_{f_n}$$ of the composition, and our starting point is to read the dual system as a machine computing this classical derivative. The pre-Schwarzian $$T_f = f''/f'$$ vanishes exactly on the [affine maps](https://en.wikipedia.org/wiki/Affine_transformation), and one level up the Schwarzian derivative

$$ S_f = T_f' - \tfrac12 T_f^2 = \biggl(\frac{f''}{f'}\biggr)' - \frac12\biggl(\frac{f''}{f'}\biggr)^2 $$

vanishes exactly on the Möbius transformations. On conformal maps, $$T_f = T_g$$ holds exactly when $$f = A \circ g$$ for a similarity $$A$$, and $$S_f = S_g$$ holds exactly when $$f = M \circ g$$ for a Möbius transformation $$M$$. Both operators obey composition laws,

$$ T_{g \circ f} = (T_g \circ f) f' + T_f \qquad\text{and}\qquad S_{g \circ f} = (S_g \circ f)(f')^2 + S_f, $$

so each is an affine cocycle, of weight one and two respectively: the operator of the inner map enters as a translation, and that of the outer map enters through one or two derivative factors. Accordingly, the dual maps

$$ F_i h = \varphi_i' \cdot (h \circ \varphi_i) + T_{\varphi_i} \qquad\text{and}\qquad G_i h = (\varphi_i')^2 \cdot (h \circ \varphi_i) + S_{\varphi_i} $$

are affine contractions of a function space, and applying them to the zero function along a word produces $$T$$ and $$S$$ of the corresponding composition. We call these the *dual projections* $$T_{\mathtt{i}}$$ and $$S_{\mathtt{i}}$$; along an infinite word they [converge uniformly](https://en.wikipedia.org/wiki/Uniform_convergence).

In $$\mathbb{R}^d$$ the pre-Schwarzian is the [vector field](https://en.wikipedia.org/wiki/Vector_field) $$T_f = \nabla \log \lVert Df \rVert$$ and the Schwarzian is $$S_f = DT_f - T_f T_f^{\top} + \tfrac12 \lvert T_f \rvert^2 I$$. Their composition laws rest on the identity $$\lVert D(g \circ f) \rVert = (\lVert Dg \rVert \circ f) \lVert Df \rVert$$, which conformality guarantees in every dimension.

The method is blind to the Cantor set. Its maps are similarities, so all of its dual projections vanish; the method is made for genuinely non-linear systems such as the three maps of the disc.

## One point is enough

In these terms our first main result reads as follows.

{% include theorem.html no="2" theorem="Theorem" %}
*Let $$\Phi$$ be a conformal iterated function system on a bounded domain $$\Omega \subset \mathbb{R}^d$$.* <br />
*(1) If $$\lVert T_{\mathtt{i}} - T_{\mathtt{j}} \rVert > 0$$ for all distinct words $$\mathtt{i}$$ and $$\mathtt{j}$$ of equal length, finite or infinite, then $$\Phi$$ satisfies the strong exponential separation condition.* <br />
*(2) If $$d \in \{1, 2\}$$ and $$\lVert S_{\mathtt{i}} - S_{\mathtt{j}} \rVert > 0$$ for all such pairs, then $$\Phi$$ satisfies the strong exponential separation condition modulo Möbius maps.*

On the line, part (1) of [Theorem 2](#theorem-2) contains the sufficient condition of Bárány, Kolossváry, and Troscheit. The Schwarzian hypothesis is the stronger of the two, since a coincidence of pre-Schwarzians forces one of Schwarzians, and it earns the stronger conclusion. In dimensions $$d \ge 3$$, [Liouville's theorem](https://en.wikipedia.org/wiki/Liouville%27s_theorem_(conformal_mappings)) makes every conformal map a Möbius transformation, so the Schwarzian vanishes identically, and only part (1) has content.

Neither hypothesis can be checked directly, since both range over infinitely many pairs of words. The criterion below checks instead a gap between the generators at single points, large compared with the geometric tail of the cocycle. On the line and at weight one, this criterion is due to Bárány, Kolossváry, and Troscheit. We state it for the line and the plane; at weight one it holds in every dimension.

{% include theorem.html no="3" theorem="Proposition" %}
*Let $$\Phi$$ be a conformal iterated function system on a bounded domain $$\Omega \subset \mathbb{R}^d$$ with $$d \in \{1, 2\}$$, let $$(P, w)$$ be $$(T, 1)$$ or $$(S, 2)$$, and put $$\beta = \max_i \lVert P_{\varphi_i} \rVert$$. If every pair of letters $$i \ne j$$ has a point $$x_{ij} \in \overline{\Omega}$$ with*

$$ \lvert P_i(x_{ij}) - P_j(x_{ij}) \rvert > \frac{2\beta\lambda_{\max}^w}{1 - \lambda_{\max}^w}, $$

*then $$\lVert P_{\mathtt{i}} - P_{\mathtt{j}} \rVert > 0$$ for all distinct words $$\mathtt{i}$$ and $$\mathtt{j}$$ of equal length, finite or infinite.*

*Proof.* Write $$\lambda = \lambda_{\max}$$. Unfolding the cocycle along a word gives $$P_{\mathtt{i}} = \sum_{k \ge 1} (f_{k-1}')^w \cdot (P_{\varphi_{i_k}} \circ f_{k-1})$$, in the notation of [the previous section](#a-dual-system-that-computes-derivatives), and $$\lvert f_{k-1}' \rvert \le \lambda^{k-1}$$ on $$\overline{\Omega}$$. The first term is $$P_{i_1}$$, and the $$k$$th term is bounded by $$\beta\lambda^{w(k-1)}$$. So if $$i_1 \ne j_1$$, then at $$x_0 = x_{i_1j_1}$$

$$ \lvert P_{\mathtt{i}}(x_0) - P_{\mathtt{j}}(x_0) \rvert \ge \lvert P_{i_1}(x_0) - P_{j_1}(x_0) \rvert - 2\beta \sum_{k \ge 2} \lambda^{w(k-1)} = \lvert P_{i_1}(x_0) - P_{j_1}(x_0) \rvert - \frac{2\beta\lambda^w}{1 - \lambda^w} > 0. $$

In general, let $$\mathtt{u} = u_1 \cdots u_m$$ be the longest common prefix of $$\mathtt{i}$$ and $$\mathtt{j}$$, and let $$\mathtt{i}'$$ and $$\mathtt{j}'$$ be the remaining words, which begin with different letters. The cocycle peels off the prefix: with $$f_{\mathtt{u}} = \varphi_{u_m} \circ \cdots \circ \varphi_{u_1}$$,

$$ P_{\mathtt{i}} - P_{\mathtt{j}} = (f_{\mathtt{u}}')^w \cdot (B \circ f_{\mathtt{u}}), \qquad B = P_{\mathtt{i}'} - P_{\mathtt{j}'}. $$

The function $$B$$ is analytic, and by the first case it is not identically zero. If the left-hand side vanished identically, then, since $$f_{\mathtt{u}}'$$ has no zeros, $$B$$ would vanish on the nonempty [open set](https://en.wikipedia.org/wiki/Open_set) $$f_{\mathtt{u}}(\Omega)$$, and the identity theorem would give $$B \equiv 0$$. &#x25A0;

For the three maps of the disc, $$\lambda_{\max} = 6/50$$ and the Schwarzians are $$S_{\varphi_1} = 0$$, $$S_{\varphi_2}(z) = -\tfrac32(5+z)^{-2}$$, and $$S_{\varphi_3}(z) = \tfrac32(5+iz)^{-2}$$, so $$\beta = 3/32$$ and the threshold at weight two is $$27/9856$$. At the origin the three Schwarzians are $$0$$, $$-3/50$$, and $$3/50$$, every pairwise gap is at least $$3/50$$, and [Proposition 3](#proposition-3) and [Theorem 2](#theorem-2) show that the system satisfies the strong exponential separation condition modulo Möbius maps, and hence also the plain one.

## Why the argument lives in the plane

We prove [Theorem 2](#theorem-2) by contradiction. If the strong exponential separation condition fails, there are distinct words $$\mathtt{i}_\ell$$ and $$\mathtt{j}_\ell$$ of lengths $$n_\ell \to \infty$$ for which $$\lVert f_{\mathtt{i}_\ell} - f_{\mathtt{j}_\ell} \rVert$$ decays faster than every exponential in $$n_\ell$$. In the plane the argument for part (1) then has four steps.

1. *Differentiate.* The difference of two compositions is holomorphic, so [Cauchy's estimate](https://en.wikipedia.org/wiki/Cauchy%27s_estimate) on a slightly smaller set bounds its first two derivatives, and hence the difference of the pre-Schwarzians, at an exponential cost that super-exponential smallness absorbs.
2. *Peel.* The identity in the proof of [Proposition 3](#proposition-3) removes the common prefix, again at an exponential cost.
3. *Take limits.* By compactness, the remaining pairs of words converge to distinct words $$\mathtt{p}$$ and $$\mathtt{q}$$ of equal length with different first letters.
4. *Conclude.* [Rouché's theorem](https://en.wikipedia.org/wiki/Rouch%C3%A9%27s_theorem) traps a disc of exponentially small radius inside the image of the prefix composition, which need not be [injective](https://en.wikipedia.org/wiki/Injective_function), and one Cauchy estimate on that disc makes every derivative of the remaining difference small at the center. In the limit every derivative of $$T_{\mathtt{p}} - T_{\mathtt{q}}$$ vanishes at a point of $$X$$, so $$T_{\mathtt{p}} = T_{\mathtt{q}}$$ by the identity theorem, contradicting the hypothesis.

Part (2) of [Theorem 2](#theorem-2) is proved in the same way. If the strong exponential separation condition modulo Möbius maps fails, there are such words together with Möbius transformations $$M_\ell$$ for which $$\lVert f_{\mathtt{i}_\ell} - M_\ell \circ f_{\mathtt{j}_\ell} \rVert$$ decays faster than every exponential. The difference is still holomorphic, because the pole of $$M_\ell$$ lies off $$f_{\mathtt{j}_\ell}(\overline{\Omega})$$, so step 1 applies to it, now bounding three derivatives instead of two, and makes the Schwarzians of $$f_{\mathtt{i}_\ell}$$ and $$M_\ell \circ f_{\mathtt{j}_\ell}$$ super-exponentially close. By the composition law, $$S_{M \circ g} = (S_M \circ g)(g')^2 + S_g = S_g$$ for every Möbius transformation $$M$$, so the Möbius maps drop out, and steps 2 to 4 run with Schwarzians in place of pre-Schwarzians. With pre-Schwarzians they would remain, since $$T_{M \circ g} = (T_M \circ g)g' + T_g$$ and $$T_M$$ vanishes only when $$M$$ is affine.

On the line, Bárány, Kolossváry, and Troscheit follow the same strategy, but there the smallness of $$f_{\mathtt{i}} - f_{\mathtt{j}}$$ is known only on an interval, with no disc for Cauchy's estimate. They differentiate by a second-order [Taylor](https://en.wikipedia.org/wiki/Taylor%27s_theorem) estimate, which loses a square root at each order of differentiation and needs uniform bounds one order higher, obtained through [Faà di Bruno's formula](https://en.wikipedia.org/wiki/Fa%C3%A0_di_Bruno%27s_formula). Their endgame splits into two cases, according to whether the common prefix stays bounded or grows. When it grows, all derivatives must be compared at a single point, and repeating the Taylor estimate, in effect, raises the super-exponential error to the power $$2^{-k}$$ at order $$k$$. In the plane, one Cauchy estimate performs all the differentiations at once, with a loss linear in the error, and the trapped disc exists whether the prefix stays bounded or grows, so the two cases merge.

The line itself is then reached through the plane. Real-analytic maps extend holomorphically to a complex neighborhood of the interval, the planar theorem applies there, and a two-constants theorem from [potential theory](https://en.wikipedia.org/wiki/Potential_theory) carries the separation back to the interval, at the price of a fixed power in the separation constant.

## What is generic, and what is open

On the line and in the plane, the hypotheses of [Theorem 2](#theorem-2) are typical. Let $$\mathcal{S}$$ be the space of conformal iterated function systems on $$\Omega$$ with a fixed extension domain $$\Omega'$$, metrized by the distance between generators on $$\overline{\Omega}$$ in the [differentiability class](https://en.wikipedia.org/wiki/Smoothness) $$\mathcal{C}^2$$.

{% include theorem.html no="4" theorem="Theorem" %}
*If $$d = 1$$, or if $$d = 2$$ and $$\Omega'$$ is [simply connected](https://en.wikipedia.org/wiki/Simply_connected_space), then the systems in $$\mathcal{S}$$ satisfying the strong exponential separation condition modulo Möbius maps contain a $$\mathcal{C}^2$$-open and [dense](https://en.wikipedia.org/wiki/Dense_set) subset, and so do those satisfying the strong exponential separation condition.*

Openness holds because the hypotheses of [Theorem 2](#theorem-2) amount to positive gaps between dual projections, which survive small perturbations. On the line, a real-analytic correction with a zero of order three at a point moves the Schwarzian there by a prescribed amount, while a zero of order four leaves it unchanged, and this localization drives the density proof. The condition modulo Möbius maps is therefore [generic](https://en.wikipedia.org/wiki/Generic_property) on the line, which sharpens the genericity theorem of Bárány, Kolossváry, and Troscheit, whose open and dense set carries only the plain condition. In the plane, Cauchy's estimates rule out such localization, and density comes from [transversality](https://en.wikipedia.org/wiki/Transversality) instead, along perturbations defined through [primitives](https://en.wikipedia.org/wiki/Antiderivative_(complex_analysis)) on $$\Omega'$$, which are single-valued when $$\Omega'$$ is simply connected.

In dimensions $$d \ge 3$$ the result is conditional, and necessarily so. Every conformal map is then Möbius, so no system is separated modulo Möbius maps, and the gap condition becomes a separation of poles. A [pigeonhole](https://en.wikipedia.org/wiki/Pigeonhole_principle) argument on the sphere shows that on [convex](https://en.wikipedia.org/wiki/Convex_set) domains this gap condition fails on an open set of nearly [homothetic](https://en.wikipedia.org/wiki/Homothety) systems, so its density needs a hypothesis. We prove it when the generators contract strongly enough and stay away from the similarities.

In the plane, Feng and Rapaport proved that exponential separation gives the expected dimensions of the self-conformal set and of every self-conformal measure, provided the generators are injective on $$\overline{\Omega}$$, the system preserves neither a point nor a real-analytic curve, and it is not holomorphically conjugate to a system of homotheties. A non-real derivative of some composition at its [fixed point](https://en.wikipedia.org/wiki/Fixed_point_(mathematics)) rules out the last two possibilities, and checking these conditions generically gives our third main result.

{% include theorem.html no="5" theorem="Theorem" %}
*Let $$\Omega \subset \mathbb{R}^2$$ be a bounded domain and let $$\Omega'$$ be simply connected. Among the systems in $$\mathcal{S}$$ whose generators are injective on $$\overline{\Omega}$$, those satisfying*

$$ \dim_{\mathrm{H}}(X) = \min\{2, \dim_{\mathrm{conf}}(\Phi)\} \qquad\text{and}\qquad \dim(\mu_{\mathbf{p}}) = \min\biggl\{2, \frac{H(\mathbf{p})}{\chi(\mathbf{p})}\biggr\} $$

*for every positive probability vector $$\mathbf{p}$$ contain a $$\mathcal{C}^2$$-open and dense subset.*

The proof gives the two formulas for every injective system that satisfies the hypothesis of [Theorem 2](#theorem-2), preserves no point, and has such a non-real derivative. The three maps of the disc qualify, with $$\varphi_3$$ supplying the non-real derivative at its fixed point. Both upper bounds are below $$1$$ for them, so the attractor of [the first section](#three-maps-of-the-disc) has $$\dim_{\mathrm{H}}(X) = \dim_{\mathrm{conf}}(\Phi)$$ and each self-conformal measure with positive weights has dimension $$H(\mathbf{p})/\chi(\mathbf{p})$$. This answers a problem left by Feng and Rapaport, who suggested extending the results of Bárány, Kolossváry, and Troscheit to holomorphic systems to obtain such explicit examples.

One open problem concerns the extension domain. When $$\Omega$$ and $$\Omega'$$ are a pair of [annuli](https://en.wikipedia.org/wiki/Annulus_(mathematics)), the [argument principle](https://en.wikipedia.org/wiki/Argument_principle) locks the periods of pre-Schwarzians in $$2\pi i\mathbb{Z}$$, and for suitable generators the perturbation family behind the planar density is unavailable. Does planar genericity hold when $$\Omega'$$ is multiply connected? The periods are locally constant and cannot by themselves force two dual projections to coincide, so finitely many period corrections might restore the argument when $$\Omega'$$ is finitely connected.

## Separation as invariance

Exponential separation is a quantitative lower bound over infinitely many pairs of compositions. [Theorem 2](#theorem-2) trades it for a qualitative statement, that no two dual projections coincide, which a few derivatives at single points can certify. What each derivative cannot see determines what it can separate. The pre-Schwarzian forgets similarities and yields the plain condition, in the plane even modulo similarities. The Schwarzian forgets Möbius maps and yields the condition modulo them, and in dimensions three and higher, where every conformal map is Möbius, only the pre-Schwarzian remains.

The whole hierarchy rests on the identity $$\lVert D(g \circ f) \rVert = (\lVert Dg \rVert \circ f) \lVert Df \rVert$$, which for general maps holds only when the directions of greatest stretch stay aligned along whole orbits. [Self-affine](https://en.wikipedia.org/wiki/Self-similarity#Self-affinity) systems carry no pre-Schwarzian information at all, every composition being affine, and the genuinely non-abelian case, of maps whose derivative has distinct [singular values](https://en.wikipedia.org/wiki/Singular_value), is open. What invariant could separate compositions of maps that stretch different directions differently?
