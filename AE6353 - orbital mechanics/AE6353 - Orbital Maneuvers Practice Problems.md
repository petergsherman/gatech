---
note_type: practice-problems
course: AE6353
topic: orbital maneuvers
tags:
- gt
- notes/practice
permalink: brain/ae6353-orbital-mechanics/ae6353-orbital-maneuvers-practice-problems
---

# AE6353 — Orbital Maneuvers Practice Problems

Ten graduate-level problems built from the 2026-10-28 lecture (impulsive maneuvers, coplanar transfers, Hohmann and bi-elliptic transfers, non-coplanar maneuvers, patched conics, gravity assists). **None of them needs a calculator.** Every answer is a symbol, an inequality, or a limit. Problems 1, 2, 4, 6, 8, 9 and 10 are mostly "given this, show that". Problems 3, 5 and 7 are more open analytical questions where you derive the condition yourself. Solutions are in collapsed boxes under each problem. Try each one before opening it.

**Notation** (used throughout)

| Symbol | Meaning |
|---|---|
| $\mu$ | gravitational parameter of the central body |
| $V_1=\sqrt{\mu/r_1}$, $V_2=\sqrt{\mu/r_2}$ | circular speeds of the inner and outer orbit |
| $R=r_2/r_1>1$ | radius ratio, so $V_2=V_1/\sqrt R$ |
| $\varepsilon=V^2/2-\mu/r$ | specific energy |
| $V_\infty$ | hyperbolic excess speed |
| $\Delta$ | miss distance (impact parameter) of a hyperbola |

All burns are impulsive. "Circular orbit" means the speed is $\sqrt{\mu/r}$ and the flight path angle is zero.

> [!warning] Corrections to the lecture notes
> Checking the transcribed notes while building these problems turned up several slips. The problems and solutions use the corrected forms.
> - $\Delta V_{tot}=\left|\Delta V_1\right|-\left|\Delta V_2\right|$ for the general coplanar transfer should be a **sum**: $\Delta V_{tot}=\left|\Delta V_1\right|+\left|\Delta V_2\right|$.
> - Bi-elliptic $\Delta V_2$: the speed on the first transfer ellipse at $r_b$ is $\sqrt{2\left(\mu/r_b+\varepsilon_{t1}\right)}$. The notes have $\mu/r_b-\varepsilon_{t1}$.
> - Phase 3 (arrival): $\varepsilon = V_\infty^2/2 = V_p^2/2-\mu/r_p$. The notes drop the square on $V_p$.
> - Flyby exit: $\bar V_2=\bar V_p+\bar V_\infty^+$. The notes label it $\bar V_1$ and drop the bar on $V_\infty^+$.

---

## Problem 1 — The Hohmann transfer in closed form

A spacecraft moves on a circular orbit of radius $r_1$ and must reach a coplanar circular orbit of radius $r_2=Rr_1$ with $R>1$, using a Hohmann transfer.

**(a)** Using the vis-viva equation, show that the two burns are

$$
\Delta V_1 = V_1\left(\sqrt{\frac{2R}{1+R}}-1\right),\qquad \Delta V_2 = \frac{V_1}{\sqrt R}\left(1-\sqrt{\frac{2}{1+R}}\right)
$$

**(b)** Show that the time of flight is $\text{ToF}=\dfrac{P_1}{2}\left(\dfrac{1+R}{2}\right)^{3/2}$, where $P_1$ is the period of the initial orbit.

**(c)** Let $R=1+\delta$ with $\delta\ll1$. Show that $\Delta V_{tot}=\tfrac12 V_1\,\delta+O\left(\delta^2\right)$, and that this equals $V_1-V_2$ to first order. Explain physically why this is the minimum conceivable cost for any transfer between these two circular orbits.

> [!success]- Solution
> **(a)** The transfer ellipse has $r_p=r_1$, $r_a=r_2$, so $a_t=\tfrac12\left(r_1+r_2\right)=\tfrac12 r_1\left(1+R\right)$. At $r_1$,
>
> $$V_{t1}^2=\mu\left(\frac{2}{r_1}-\frac{1}{a_t}\right)=\frac{\mu}{r_1}\left(2-\frac{2}{1+R}\right)=V_1^2\,\frac{2R}{1+R}$$
>
> Both velocities are tangential ($\gamma=0$), so $\Delta V_1=V_{t1}-V_1$, which is the first result. At $r_2$,
>
> $$V_{t2}^2=\mu\left(\frac{2}{r_2}-\frac{2}{r_1+r_2}\right)=\frac{2\mu\,r_1}{r_2\left(r_1+r_2\right)}=V_1^2\,\frac{2}{R\left(1+R\right)}$$
>
> so $\Delta V_2=V_2-V_{t2}=\dfrac{V_1}{\sqrt R}-\dfrac{V_1}{\sqrt R}\sqrt{\dfrac{2}{1+R}}$, the second result.
>
> **(b)** The transfer is half an ellipse, so $\text{ToF}=\pi\sqrt{a_t^3/\mu}$. Write $a_t=r_1\left(1+R\right)/2$ and $P_1=2\pi\sqrt{r_1^3/\mu}$:
>
> $$\text{ToF}=\pi\sqrt{\frac{r_1^3}{\mu}}\left(\frac{1+R}{2}\right)^{3/2}=\frac{P_1}{2}\left(\frac{1+R}{2}\right)^{3/2}$$
>
> **(c)** $\dfrac{2R}{1+R}=\dfrac{1+\delta}{1+\delta/2}\approx1+\dfrac\delta2$, so $\Delta V_1\approx V_1\dfrac\delta4$. Also $\sqrt{2/(1+R)}=\left(1+\delta/2\right)^{-1/2}\approx1-\dfrac\delta4$, so $\Delta V_2\approx V_1\dfrac\delta4$. The sum is $\tfrac12V_1\delta$. Meanwhile $V_1-V_2=V_1\left(1-\left(1+\delta\right)^{-1/2}\right)\approx\tfrac12V_1\delta$.
>
> Physically, the spacecraft must change its speed from $V_1$ to $V_2$, so no maneuver can cost less than $\left|V_1-V_2\right|$ (triangle inequality on the velocity change). For nearly equal orbits the Hohmann transfer is essentially a gentle two-step slide down in speed with no wasted direction change, so it achieves that bound to first order.

---

## Problem 2 — Hohmann vs. bi-elliptic vs. bi-parabolic

Same two circular orbits as Problem 1, now with a three-burn bi-elliptic transfer whose intermediate apoapsis is $r_b>r_2$.

**(a)** Write $\Delta V_2$ at $r_b$ as a difference of two speeds and show that it equals

$$
\Delta V_2=\sqrt{\frac{2\mu\,r_2}{r_b\left(r_b+r_2\right)}}-\sqrt{\frac{2\mu\,r_1}{r_b\left(r_b+r_1\right)}}
$$

and that $\Delta V_2\to0$ as $r_b\to\infty$.

**(b)** Using (a), show that in the bi-parabolic limit

$$
\frac{\Delta V_{tot}}{V_1}=\left(\sqrt2-1\right)\left(1+\frac{1}{\sqrt R}\right)
$$

**(c)** Show that for $R\gg1$ the Hohmann cost exceeds the bi-parabolic cost by approximately $\left(2-\sqrt2\right)V_1/\sqrt R$.

**(d)** Show also that Hohmann is cheaper for $R$ close to $1$. Conclude, without computing anything, that there is at least one critical $R^*$ where the two costs are equal.

> [!success]- Solution
> **(a)** At $r_b$ the first ellipse has $a_{t1}=\tfrac12\left(r_1+r_b\right)$ and the second has $a_{t2}=\tfrac12\left(r_2+r_b\right)$. Both burns are tangential, so $\Delta V_2=\left|V_{t2}\left(r_b\right)-V_{t1}\left(r_b\right)\right|$ with $V_{ti}^2=\mu\left(\dfrac{2}{r_b}-\dfrac{2}{r_i+r_b}\right)=\dfrac{2\mu\,r_i}{r_b\left(r_b+r_i\right)}$. This gives the stated expression.
>
> Each term is $\sim\sqrt{2\mu r_i}/r_b$ for large $r_b$. So $\Delta V_2\approx\dfrac{\sqrt{2\mu}}{r_b}\left(\sqrt{r_2}-\sqrt{r_1}\right)\to0$.
>
> **(b)** As $r_b\to\infty$ the first transfer orbit becomes a parabola at $r_1$, so $V_{t1}\to\sqrt{2\mu/r_1}=\sqrt2V_1$ and $\Delta V_1\to\left(\sqrt2-1\right)V_1$. Likewise $\left|\Delta V_3\right|\to\sqrt{2\mu/r_2}-\sqrt{\mu/r_2}=\left(\sqrt2-1\right)V_2=\left(\sqrt2-1\right)V_1/\sqrt R$. With $\Delta V_2\to0$ the sum is the stated result.
>
> **(c)** Expand $\dfrac{\Delta V_H}{V_1}$ from Problem 1 for large $R$. First, $\sqrt{\dfrac{2R}{1+R}}=\sqrt2\left(1+\dfrac1R\right)^{-1/2}\approx\sqrt2\left(1-\dfrac{1}{2R}\right)$, so $\dfrac{\Delta V_1}{V_1}\approx\sqrt2-1-\dfrac{\sqrt2}{2R}$. Second, $\dfrac{\Delta V_2}{V_1}\approx\dfrac{1}{\sqrt R}\left(1-\dfrac{\sqrt2}{\sqrt R}\right)=\dfrac{1}{\sqrt R}-\dfrac{\sqrt2}{R}$. Then
>
> $$\frac{\Delta V_H}{V_1}\approx\left(\sqrt2-1\right)+\frac{1}{\sqrt R}-\frac{3\sqrt2}{2R}$$
>
> Subtracting the bi-parabolic result,
>
> $$\frac{\Delta V_H-\Delta V_{BP}}{V_1}\approx\frac{1-\left(\sqrt2-1\right)}{\sqrt R}-\frac{3\sqrt2}{2R}=\frac{2-\sqrt2}{\sqrt R}-\frac{3\sqrt2}{2R}>0\quad\text{for large }R$$
>
> **(d)** At $R=1+\delta$, Problem 1 gives $\Delta V_H\approx\tfrac12\delta V_1\to0$, while the bi-parabolic cost tends to $2\left(\sqrt2-1\right)V_1>0$. So $\Delta V_H<\Delta V_{BP}$ near $R=1$ and $\Delta V_H>\Delta V_{BP}$ for large $R$. Both are continuous in $R$, so by the intermediate value theorem there is an $R^*$ in between with equality. (The lecture quotes $R^*\approx11.94$.)

---

## Problem 3 — Where and how to burn: the Oberth effect and apsis effectiveness

A spacecraft is on an elliptical orbit with semimajor axis $a$ and eccentricity $e$. Its speeds at periapsis and apoapsis are $V_p$ and $V_a$.

**(a)** A burn of fixed magnitude $\left|\Delta\bar V\right|$ is applied at a point where the speed is $V$. Show that the change in specific energy is $\Delta\varepsilon=\bar V\cdot\Delta\bar V+\tfrac12\left|\Delta\bar V\right|^2$. Conclude that, at fixed $\left|\Delta\bar V\right|$, the energy gain is largest for a tangential burn, and the gain grows with the speed at which the burn happens.

**(b)** Show that a small tangential burn $\delta V$ at periapsis changes the apoapsis radius by $\delta r_a=\dfrac{4a^2V_p}{\mu}\,\delta V$ (to first order, leaving $r_p$ unchanged). Show that the same $\delta V$ applied at apoapsis changes the periapsis radius by $\delta r_p=\dfrac{4a^2V_a}{\mu}\,\delta V$.

**(c)** Show that $\dfrac{V_p}{V_a}=\dfrac{1+e}{1-e}$. Interpret: how much more effective at changing the opposite apse is a burn at periapsis than a burn at apoapsis?

**(d)** Let $\varepsilon<0$ be the energy of the orbit. Show that the $\Delta V$ needed to reach escape energy ($\varepsilon=0$) with a tangential burn at radius $r$ is $\sqrt{V^2+2\left|\varepsilon\right|}-V$ and is a strictly decreasing function of the local speed $V$. Conclude that it is cheapest to escape from periapsis.

> [!success]- Solution
> **(a)** After the burn the velocity is $\bar V+\Delta\bar V$, so the new kinetic energy per unit mass is $\tfrac12\left|\bar V+\Delta\bar V\right|^2=\tfrac12V^2+\bar V\cdot\Delta\bar V+\tfrac12\left|\Delta\bar V\right|^2$. The position, and therefore the potential, is unchanged, so $\Delta\varepsilon=\bar V\cdot\Delta\bar V+\tfrac12\left|\Delta\bar V\right|^2$.
>
> For fixed $\left|\Delta\bar V\right|$ the second term is fixed and $\bar V\cdot\Delta\bar V=V\left|\Delta\bar V\right|\cos\phi$ is maximal when $\phi=0$ (tangential). For a tangential burn $\Delta\varepsilon=\left(V+\tfrac12\Delta V\right)\Delta V$, which increases with $V$. That is the Oberth effect: the same propellant buys more energy when the spacecraft is moving fast.
>
> **(b)** $a=-\mu/2\varepsilon$ gives $\dfrac{da}{d\varepsilon}=\dfrac{\mu}{2\varepsilon^2}=\dfrac{2a^2}{\mu}$. A small tangential burn has $\delta\varepsilon=V\delta V$, so $\delta a=\dfrac{2a^2V}{\mu}\delta V$. A burn at periapsis leaves that point on the new orbit, so $r_p$ is unchanged and $\delta r_a=2\,\delta a$ (since $r_a=2a-r_p$). Hence $\delta r_a=\dfrac{4a^2V_p}{\mu}\delta V$. The same argument at apoapsis gives $\delta r_p=2\delta a=\dfrac{4a^2V_a}{\mu}\delta V$.
>
> **(c)** At the apsides $\gamma=0$, so $h=r_pV_p=r_aV_a$ and $\dfrac{V_p}{V_a}=\dfrac{r_a}{r_p}=\dfrac{a\left(1+e\right)}{a\left(1-e\right)}$. From (b), $\dfrac{\delta r_a\ \text{(burn at }p)}{\delta r_p\ \text{(burn at }a)}=\dfrac{V_p}{V_a}=\dfrac{1+e}{1-e}$. So for the same $\delta V$, a periapsis burn moves the apoapsis by $\frac{1+e}{1-e}$ times as much as an apoapsis burn moves the periapsis. As $e\to1$ the factor diverges.
>
> **(d)** At radius $r$ the escape speed satisfies $V_{esc}^2=2\mu/r$, and the current speed satisfies $V^2=2\left(\varepsilon+\mu/r\right)$. Eliminating $\mu/r$: $V_{esc}^2=V^2-2\varepsilon=V^2+2\left|\varepsilon\right|$. So $\Delta V_{esc}=g\left(V\right)=\sqrt{V^2+2\left|\varepsilon\right|}-V$, and
>
> $$g'\left(V\right)=\frac{V}{\sqrt{V^2+2\left|\varepsilon\right|}}-1<0$$
>
> Since $V_p>V_a$, $g\left(V_p\right)<g\left(V_a\right)$ and escaping from periapsis is cheaper.

---

## Problem 4 — The general coplanar transfer: closed form, and why tangent is best

A spacecraft is on a circular orbit of radius $r_1$. It performs one burn to enter a transfer conic with semimajor axis $a_t$, semi-latus rectum $p_t$ and eccentricity $e_t$, which passes through the burn point $r_1$ at flight path angle $\gamma_t$ (the initial flight path angle is zero).

**(a)** Using $h_t=r_1V_{t1}\cos\gamma_t$ and the law of cosines, show that the first burn satisfies

$$
\Delta V_1^2=\frac{\mu}{r_1}\left[3-\frac{r_1}{a_t}-2\sqrt{\frac{p_t}{r_1}}\right]
$$

**(b)** Specialize to a transfer tangent at its periapsis and to a transfer tangent at its apoapsis. Show that you recover $\Delta V_1=V_1\left(\sqrt{1+e_t}-1\right)$ and $\Delta V_1=V_1\left(1-\sqrt{1-e_t}\right)$ respectively.

**(c)** Fix the transfer energy (that is, fix $a_t$). Show that the first-burn cost is smallest when the transfer is tangent to the initial orbit. (The conic must still reach $r_1$.)

**(d)** For a two-burn transfer, the conic must reach both $r_1$ and $r_2$. Show that the condition "tangent to both circles" is possible only for $a_t=\tfrac12\left(r_1+r_2\right)$, i.e. the Hohmann ellipse.

> [!success]- Solution
> **(a)** $\Delta V_1^2=V_1^2+V_{t1}^2-2V_1V_{t1}\cos\gamma_t$. Now $V_1^2=\mu/r_1$ and $V_{t1}^2=\mu\left(\dfrac{2}{r_1}-\dfrac{1}{a_t}\right)$. The cross term uses $V_{t1}\cos\gamma_t=\dfrac{h_t}{r_1}=\dfrac{\sqrt{\mu p_t}}{r_1}$:
>
> $$2V_1V_{t1}\cos\gamma_t=2\sqrt{\frac{\mu}{r_1}}\frac{\sqrt{\mu p_t}}{r_1}=\frac{2\mu}{r_1}\sqrt{\frac{p_t}{r_1}}$$
>
> Therefore $\Delta V_1^2=\dfrac{\mu}{r_1}\left[1+2-\dfrac{r_1}{a_t}-2\sqrt{\dfrac{p_t}{r_1}}\right]$.
>
> **(b)** Periapsis tangent: $r_1=a_t\left(1-e_t\right)$, so $r_1/a_t=1-e_t$ and $p_t/r_1=a_t\left(1-e_t^2\right)/\left[a_t\left(1-e_t\right)\right]=1+e_t$. The bracket becomes $2+e_t-2\sqrt{1+e_t}=\left(\sqrt{1+e_t}-1\right)^2$.
>
> Apoapsis tangent: $r_1=a_t\left(1+e_t\right)$, so $r_1/a_t=1+e_t$ and $p_t/r_1=1-e_t$. The bracket becomes $2-e_t-2\sqrt{1-e_t}=\left(1-\sqrt{1-e_t}\right)^2$.
>
> **(c)** With $a_t$ fixed, $V_{t1}$ is fixed, so only the cross term in (a) depends on the transfer shape, and $\Delta V_1^2$ is a decreasing function of $p_t$. Now $p_t=a_t\left(1-e_t^2\right)$ decreases with $e_t$, so we want the smallest allowed $e_t$. The conic reaches radius $r_1$ only if $r_p\le r_1\le r_a$, i.e. $a_t\left(1-e_t\right)\le r_1\le a_t\left(1+e_t\right)$, i.e. $e_t\ge\left|1-r_1/a_t\right|$. The smallest allowed $e_t$ makes one of these an equality, so $r_1$ is an apsis, so the burn is tangent ($\gamma_t=0$).
>
> **(d)** The conic must satisfy $e_t\ge\left|1-r_1/a_t\right|$ and $e_t\ge\left|1-r_2/a_t\right|$. Tangency at both circles needs $e_t$ to equal both. Since $r_1<r_2$, we need $1-r_1/a_t=-\left(1-r_2/a_t\right)$ (the other sign would force $r_1=r_2$). This gives $2=\left(r_1+r_2\right)/a_t$, i.e. $a_t=\tfrac12\left(r_1+r_2\right)$.

---

## Problem 5 — Splitting a plane change between the two Hohmann burns

Two circular orbits of radii $r_1<r_2$ have a common line of nodes and their planes differ by $\Delta i$. A Hohmann-type transfer ellipse has its apse line along the line of nodes, so both burns happen at nodes. Let the speed on the transfer ellipse be $V_p$ at $r_1$ and $V_a$ at $r_2$. The first burn rotates the velocity vector out of plane by an angle $\alpha$ and the second by $\beta=\Delta i-\alpha$.

**(a)** Write the total cost $f\left(\alpha\right)=\Delta V_1\left(\alpha\right)+\Delta V_2\left(\Delta i-\alpha\right)$.

**(b)** Show that putting all of the plane change in the first burn ($\alpha=\Delta i$) or all in the second ($\alpha=0$) is never optimal for $0<\Delta i<\pi$ (assume $R\ne1$ so that $V_p\ne V_1$ and $V_a\ne V_2$).

**(c)** Derive the stationarity condition for the optimal $\alpha$, and interpret it geometrically in terms of the transfer-orbit velocity vectors.

**(d)** For small $\Delta i$, show that the optimal split is $\dfrac{\alpha^*}{\Delta i}=\dfrac{k_2}{k_1+k_2}$ with $k_1=\dfrac{V_1V_p}{\left|V_p-V_1\right|}$ and $k_2=\dfrac{V_aV_2}{\left|V_2-V_a\right|}$. Then show that as $R\to\infty$ almost all of the plane change should be done at $r_2$.

> [!success]- Solution
> **(a)** By the law of cosines, $\Delta V_1\left(\alpha\right)=\sqrt{V_1^2+V_p^2-2V_1V_p\cos\alpha}$ and $\Delta V_2\left(\beta\right)=\sqrt{V_2^2+V_a^2-2V_2V_a\cos\beta}$. So $f\left(\alpha\right)=\Delta V_1\left(\alpha\right)+\Delta V_2\left(\Delta i-\alpha\right)$.
>
> **(b)** $\dfrac{d\Delta V_1}{d\alpha}=\dfrac{V_1V_p\sin\alpha}{\Delta V_1}$ and similarly for $\Delta V_2$. Then $f'\left(\alpha\right)=\dfrac{V_1V_p\sin\alpha}{\Delta V_1}-\dfrac{V_2V_a\sin\left(\Delta i-\alpha\right)}{\Delta V_2}$.
>
> At $\alpha=0$ the first term vanishes (it is nonzero in the denominator because $V_p\ne V_1$) and the second is positive, so $f'\left(0\right)<0$: increasing $\alpha$ from zero lowers the cost. At $\alpha=\Delta i$ the second term vanishes and the first is positive, so $f'\left(\Delta i\right)>0$: decreasing $\alpha$ lowers the cost. Neither endpoint can be a minimum, so the optimum is interior. The reason is that $\Delta V$ is flat in the rotation angle near zero rotation, so the first few degrees of plane change at each burn are almost free.
>
> **(c)** Setting $f'=0$:
>
> $$\frac{V_1V_p\sin\alpha}{\Delta V_1}=\frac{V_2V_a\sin\beta}{\Delta V_2}$$
>
> Geometrically, $V_1V_p\sin\alpha=\left|\bar V_p\times\bar V_1\right|=\left|\bar V_p\times\Delta\bar V_1\right|$, so the left side is the component of the transfer-orbit velocity **perpendicular to the burn direction** at the first burn. The condition says that this perpendicular component must be equal at the two burns.
>
> **(d)** For small angles, $\Delta V_1^2=\left(V_p-V_1\right)^2+2V_1V_p\left(1-\cos\alpha\right)\approx\left(V_p-V_1\right)^2+V_1V_p\alpha^2$, so $\Delta V_1\approx\left|V_p-V_1\right|+\dfrac12k_1\alpha^2$. Similarly $\Delta V_2\approx\left|V_2-V_a\right|+\dfrac12k_2\beta^2$. Minimizing $k_1\alpha^2+k_2\left(\Delta i-\alpha\right)^2$ gives $k_1\alpha=k_2\left(\Delta i-\alpha\right)$, so $\alpha^*=\Delta i\,\dfrac{k_2}{k_1+k_2}$.
>
> For $R\to\infty$, $V_p\to\sqrt2V_1$ so $k_1\to\dfrac{\sqrt2}{\sqrt2-1}V_1$ stays finite. But $V_a=V_1\sqrt{\dfrac{2}{R\left(1+R\right)}}\approx\dfrac{\sqrt2V_1}{R}\ll V_2=\dfrac{V_1}{\sqrt R}$, so $k_2\approx V_a\to0$. Therefore $\alpha^*/\Delta i\to0$: do almost all of the plane change at the slow apoapsis.

---

## Problem 6 — Combining a plane change with a speed change in one burn

At a node, a spacecraft has speed $V_a$ on the initial orbit and must end up with speed $V_c$ on a final orbit whose plane is rotated by $\Delta i$ about the line of nodes (same radius, same flight path angle).

**(a)** Show that the single-burn cost is $\Delta V^2=V_a^2+V_c^2-2V_aV_c\cos\Delta i$.

**(b)** Show that a combined burn is never more expensive than doing the speed change and the plane change as two separate burns, and say when they are equal. (The separate burns cost $\left|V_c-V_a\right|$ and $2V_c\sin\tfrac{\Delta i}{2}$.)

**(c)** Show that for small $\Delta i$, $\Delta V^2\approx\left(V_c-V_a\right)^2+V_aV_c\,\Delta i^2$.

**(d)** Find the direction of the thrust vector. Show in particular that for a pure plane change ($V_c=V_a$) the thrust must be tilted backwards by $\Delta i/2$ from the orbit normal, not applied exactly normal to the plane.

> [!success]- Solution
> **(a)** Take the node along $\hat x$ with the initial velocity $V_a\hat x$ in the initial plane. The final velocity is $V_c\left(\cos\Delta i\,\hat x+\sin\Delta i\,\hat z\right)$ where $\hat z$ is normal to the initial plane. Then
>
> $$\Delta\bar V=\left(V_c\cos\Delta i-V_a\right)\hat x+V_c\sin\Delta i\,\hat z$$
>
> $$\left|\Delta\bar V\right|^2=V_c^2\cos^2\Delta i-2V_aV_c\cos\Delta i+V_a^2+V_c^2\sin^2\Delta i=V_a^2+V_c^2-2V_aV_c\cos\Delta i$$
>
> **(b)** Burn 1 changes the speed along the velocity: $\Delta\bar V_1=\left(V_c-V_a\right)\hat x$. Burn 2 rotates a vector of length $V_c$ by $\Delta i$: $\left|\Delta\bar V_2\right|=2V_c\sin\tfrac{\Delta i}{2}$. The velocity changes add, so $\Delta\bar V_1+\Delta\bar V_2=\Delta\bar V$. The triangle inequality gives $\left|\Delta\bar V\right|\le\left|\Delta\bar V_1\right|+\left|\Delta\bar V_2\right|$, with equality only when $\Delta\bar V_1$ and $\Delta\bar V_2$ are parallel. $\Delta\bar V_2$ is perpendicular to the bisector of the two $V_c$ directions, so it points along $\hat x$ only in degenerate cases: $\Delta i=0$ (no plane change), or $V_c=V_a$ (then $\Delta\bar V_1=0$ and the two strategies are the same burn). For $V_c\ne V_a$ and $0<\Delta i<\pi$ the combined burn is strictly cheaper.
>
> **(c)** $\cos\Delta i\approx1-\tfrac12\Delta i^2$, so $\Delta V^2\approx V_a^2+V_c^2-2V_aV_c+V_aV_c\Delta i^2=\left(V_c-V_a\right)^2+V_aV_c\Delta i^2$.
>
> **(d)** The in-plane component is $V_c\cos\Delta i-V_a$ and the out-of-plane component is $V_c\sin\Delta i$, so the out-of-plane steering angle is $\tan\beta=\dfrac{V_c\sin\Delta i}{V_c\cos\Delta i-V_a}$ measured from $\hat x$. For $V_c=V_a=V$:
>
> $$\Delta\bar V=V\left(\cos\Delta i-1\right)\hat x+V\sin\Delta i\,\hat z=2V\sin\tfrac{\Delta i}{2}\left(-\sin\tfrac{\Delta i}{2}\,\hat x+\cos\tfrac{\Delta i}{2}\,\hat z\right)$$
>
> The unit vector in parentheses is $\hat z$ rotated by $\Delta i/2$ toward $-\hat x$. So the thrust is normal to the *bisector* of the initial and final velocities, tilted backwards by $\Delta i/2$ from the orbit normal. This also shows the magnitude $2V\sin\tfrac{\Delta i}{2}$ from the lecture.

---

## Problem 7 — When does a three-impulse plane change beat a direct one?

A spacecraft is on a circular orbit of radius $r_1$ and must change only its inclination by $\Delta i$. Write $s=\sin\tfrac{\Delta i}{2}$ and consider two strategies:

- **Direct:** one burn at a node, cost $2sV_1$.
- **Three-impulse:** a tangential burn that raises the apoapsis to $r_b=xr_1$ ($x>1$), a pure plane change at apoapsis, and a tangential burn back into a circular orbit of radius $r_1$ (in the new plane). Assume the nodes lie on the apse line.

**(a)** Show that the three-impulse cost is $\Delta V_3=2V_1\left[A\left(x\right)+sC\left(x\right)\right]$ with $A=\sqrt{\dfrac{2x}{1+x}}-1$ and $C=\sqrt{\dfrac{2}{x\left(1+x\right)}}$.

**(b)** Show that $\Delta V_3<2sV_1$ if and only if $s>A\left(x\right)/B\left(x\right)$ where $B=1-C$.

**(c)** Show that $A\left(x\right)/B\left(x\right)\ge\tfrac13$ for all $x>1$, with $A/B\to\tfrac13$ as $x\to1^+$. Conclude that **some** three-impulse transfer beats the direct plane change if and only if $\sin\tfrac{\Delta i}{2}>\tfrac13$, i.e. $\Delta i>2\arcsin\tfrac13\approx38.9^\circ$.

**(d)** Show that the bi-parabolic version ($x\to\infty$) beats the direct plane change if and only if $s>\sqrt2-1$ (about $48.9^\circ$). Explain why this threshold is higher than the one in (c).

> [!success]- Solution
> **(a)** The tangential raise costs $\Delta V_t=V_1\left(\sqrt{\dfrac{2x}{1+x}}-1\right)=V_1A$ (Problem 1 with $R=x$) and the return burn costs the same. At apoapsis the speed is $V_b=V_1\sqrt{\dfrac{2}{x\left(1+x\right)}}=V_1C$ and a pure plane change there costs $2V_b\sin\tfrac{\Delta i}{2}=2sV_1C$. Total: $2V_1A+2sV_1C$.
>
> **(b)** $\Delta V_3<2sV_1\iff A+sC<s\iff A<s\left(1-C\right)=sB$. For $x>1$, $C<1$ so $B>0$, and the condition is $s>A/B$.
>
> **(c)** We need $\dfrac AB\ge\dfrac13\iff3A-B\ge0$ (with $B>0$):
>
> $$3A-B=3\sqrt{\frac{2x}{1+x}}+\sqrt{\frac{2}{x\left(1+x\right)}}-4=\frac{\sqrt2\left(3x+1\right)}{\sqrt{x\left(1+x\right)}}-4$$
>
> This is $\ge0$ iff $\sqrt2\left(3x+1\right)\ge4\sqrt{x\left(1+x\right)}$, i.e. (squaring) $2\left(3x+1\right)^2\ge16x\left(1+x\right)$, i.e. $9x^2+6x+1\ge8x^2+8x$, i.e. $\left(x-1\right)^2\ge0$. True, with equality only at $x=1$.
>
> Hence $A/B>\tfrac13$ for every $x>1$. If $s\le\tfrac13$ then $s\le A/B$ for all $x$ and no three-impulse transfer beats the direct one. If $s>\tfrac13$, then because $A/B\to\tfrac13$ as $x\to1^+$ (L'Hôpital: $A'\left(1\right)=\tfrac14$, $B'\left(1\right)=\tfrac34$), there is an $x$ close to $1$ with $A/B<s$, and that transfer wins.
>
> **(d)** As $x\to\infty$: $A\to\sqrt2-1$ and $C\to0$, so $B\to1$ and $\Delta V_3\to2\left(\sqrt2-1\right)V_1$. This is below $2sV_1$ iff $s>\sqrt2-1$. The limit is higher than $\tfrac13$ because $A/B$ is increasing in $x$ (it goes from $\tfrac13$ at $x=1$ to $\sqrt2-1\approx0.414$ at $x=\infty$): a large apoapsis costs a lot of $\Delta V$ for raising and lowering the orbit, and that overhead is only worth it for large plane changes. The sweet spot for moderate $\Delta i$ is a small apoapsis raise, where the apoapsis speed is already a bit lower than $V_1$ but the raise is still cheap.

---

## Problem 8 — Departure from a parking orbit (patched-conic phase 1)

A spacecraft in a circular parking orbit of radius $r_p$ about a planet (gravitational parameter $\mu$) must leave with hyperbolic excess speed $V_\infty$. The burn is applied at periapsis of the escape hyperbola, with no plane change. Treat $r_{SOI}\approx\infty$.

**(a)** Show that $\Delta V=\sqrt{V_\infty^2+\dfrac{2\mu}{r_p}}-\sqrt{\dfrac{\mu}{r_p}}$, and that the hyperbola's eccentricity is $e=1+\dfrac{r_pV_\infty^2}{\mu}$.

**(b)** Show that the outgoing asymptote makes an angle $\theta_\infty=\arccos\left(-1/e\right)$ with the periapsis direction. What does this say about where on the parking orbit the burn must happen relative to the desired $\bar V_\infty$ direction?

**(c)** For fixed $V_\infty$, find the parking-orbit radius that minimizes $\Delta V$. Show that the minimum is $\Delta V_{min}=V_\infty/\sqrt2$, and that at the optimum $e=3$ and $V_p=2V_{circ}$.

> [!success]- Solution
> **(a)** Energy on the hyperbola: $\varepsilon=\tfrac12V_\infty^2=\tfrac12V_p^2-\mu/r_p$, so $V_p=\sqrt{V_\infty^2+2\mu/r_p}$. The parking-orbit speed is $\sqrt{\mu/r_p}$ and both velocities are tangential, so $\Delta V=V_p-\sqrt{\mu/r_p}$.
>
> For the eccentricity, $a=-\mu/2\varepsilon$ has magnitude $\mu/V_\infty^2$ for a hyperbola. Periapsis is $r_p=\left|a\right|\left(e-1\right)$, so $e=1+r_p/\left|a\right|=1+\dfrac{r_pV_\infty^2}{\mu}$.
>
> **(b)** On the conic $r=\dfrac{p}{1+e\cos\theta}\to\infty$ when $\cos\theta_\infty=-1/e$. So the asymptote lies at $\theta_\infty\in\left(90^\circ,180^\circ\right)$ from periapsis. The burn point (periapsis) is therefore *behind* the planet with respect to the desired departure direction, at an angle $\theta_\infty>90^\circ$ from it. It is not at the point nearest the departure direction.
>
> **(c)** Let $u=\mu/r_p$. Then $\Delta V\left(u\right)=\sqrt{V_\infty^2+2u}-\sqrt u$ and
>
> $$\frac{d\Delta V}{du}=\frac{1}{\sqrt{V_\infty^2+2u}}-\frac{1}{2\sqrt u}=0\ \Rightarrow\ 4u=V_\infty^2+2u\ \Rightarrow\ u=\frac{V_\infty^2}{2},\ \ r_p=\frac{2\mu}{V_\infty^2}$$
>
> It is a minimum, since $\Delta V\to V_\infty$ as $u\to0$ and $\Delta V\to\infty$ as $u\to\infty$ (the $\sqrt{2u}-\sqrt u$ term grows), while the stationary value is smaller than $V_\infty$ (see below). At that point $V_{circ}=\sqrt u=V_\infty/\sqrt2$ and $V_p=\sqrt{V_\infty^2+V_\infty^2}=\sqrt2V_\infty$, so $\Delta V_{min}=\sqrt2V_\infty-V_\infty/\sqrt2=V_\infty/\sqrt2$, $V_p/V_{circ}=2$, and $e=1+\dfrac{2\mu}{V_\infty^2}\dfrac{V_\infty^2}{\mu}=3$.

---

## Problem 9 — Arrival at a planet (patched-conic phase 3)

A spacecraft arrives at a planet with hyperbolic excess speed $V_\infty$ (relative to the planet) and miss distance $\Delta$, aiming for a periapsis radius $r_p$.

**(a)** Using $h=V_\infty\Delta=r_pV_p$ show that $\Delta=r_p\sqrt{1+\dfrac{2\mu}{r_pV_\infty^2}}$, and that $\Delta$ equals the semi-minor axis $b=\left|a\right|\sqrt{e^2-1}$ of the hyperbola. Conclude that $\Delta>r_p$ (gravitational focusing).

**(b)** The spacecraft captures into an elliptical orbit with periapsis $r_p$ and eccentricity $e_c$ by a single burn at periapsis. Show that

$$
\Delta V_{cap}=\sqrt{V_\infty^2+\frac{2\mu}{r_p}}-\sqrt{\frac{\mu\left(1+e_c\right)}{r_p}}
$$

**(c)** Show that, relative to capture into a circular orbit of radius $r_p$, the saving is $\sqrt{\mu/r_p}\left(\sqrt{1+e_c}-1\right)$ and increases with $e_c$.

**(d)** Take the limit $e_c\to1$ (parabolic capture). Show that if $V_\infty\ll V_{esc,p}=\sqrt{2\mu/r_p}$, then $\Delta V_{cap}\approx\dfrac{V_\infty^2}{2V_{esc,p}}$, i.e. the capture cost is quadratic in $V_\infty$.

**(e)** For entry instead of capture, the target is a flight path angle $\gamma_{atm}$ at radius $r_{atm}$. Show that $\Delta=\Delta_{graze}\cos\gamma_{atm}$, where $\Delta_{graze}=r_{atm}\sqrt{1+2\mu/\left(r_{atm}V_\infty^2\right)}$ is the miss distance of a trajectory that just grazes $r_{atm}$. Interpret the result.

> [!success]- Solution
> **(a)** $V_p^2=V_\infty^2+2\mu/r_p$, so $\Delta=\dfrac{r_pV_p}{V_\infty}=r_p\sqrt{1+\dfrac{2\mu}{r_pV_\infty^2}}$. For the semi-minor axis, $\left|a\right|=\mu/V_\infty^2$ and $e=1+r_pV_\infty^2/\mu$, so
>
> $$e^2-1=\frac{2r_pV_\infty^2}{\mu}+\frac{r_p^2V_\infty^4}{\mu^2}\ \Rightarrow\ b^2=\left|a\right|^2\left(e^2-1\right)=\frac{2\mu r_p}{V_\infty^2}+r_p^2=\Delta^2$$
>
> The square root is $>1$, so $\Delta>r_p$: the planet's gravity bends the path inwards, so you must aim wider than $r_p$ to reach periapsis radius $r_p$.
>
> **(b)** The capture ellipse has $r_p$ as periapsis, so $V_{p,c}^2=\dfrac{\mu\left(1+e_c\right)}{r_p}$ (vis-viva at periapsis: $V_p^2=h^2/r_p^2=\mu p/r_p^2=\mu\left(1+e_c\right)/r_p$). Both velocities are tangential so $\Delta V_{cap}=V_p-V_{p,c}$.
>
> **(c)** The circular case is $e_c=0$: $\Delta V_{circ}=V_p-\sqrt{\mu/r_p}$. The difference is $\sqrt{\mu/r_p}\left(\sqrt{1+e_c}-1\right)$, increasing in $e_c$.
>
> **(d)** At $e_c=1$, $\sqrt{\mu\left(1+e_c\right)/r_p}=\sqrt{2\mu/r_p}=V_{esc,p}$, so $\Delta V_{cap}=\sqrt{V_\infty^2+V_{esc,p}^2}-V_{esc,p}\approx V_{esc,p}\left[1+\dfrac{V_\infty^2}{2V_{esc,p}^2}\right]-V_{esc,p}=\dfrac{V_\infty^2}{2V_{esc,p}}$.
>
> **(e)** The velocity at $r_{atm}$ satisfies $V_{atm}^2=V_\infty^2+2\mu/r_{atm}$ and angular momentum gives $h=V_\infty\Delta=r_{atm}V_{atm}\cos\gamma_{atm}$, so $\Delta=\dfrac{r_{atm}V_{atm}}{V_\infty}\cos\gamma_{atm}=\Delta_{graze}\cos\gamma_{atm}$, where $\cos\gamma_{atm}=1$ ($\gamma_{atm}=0$) is the grazing trajectory. So: any $\Delta<\Delta_{graze}$ intersects the atmosphere; the closer $\Delta$ gets to $\Delta_{graze}$, the shallower the entry; $\Delta>\Delta_{graze}$ misses the atmosphere altogether. The entry FPA is $\gamma_{atm}=\pm\arccos\left(\Delta/\Delta_{graze}\right)$.

---

## Problem 10 — Gravity assist: how much can a flyby change the heliocentric velocity?

A spacecraft passes a planet moving with heliocentric velocity $\bar V_p$. Treat the SOI as infinitely large and the encounter as instantaneous in the heliocentric frame. Before and after the encounter the heliocentric velocities are $\bar V^-=\bar V_p+\bar V_\infty^-$ and $\bar V^+=\bar V_p+\bar V_\infty^+$, and the flyby hyperbola has periapsis radius $r_p$.

**(a)** Show that $\left\|\bar V_\infty^+\right\|=\left\|\bar V_\infty^-\right\|=V_\infty$.

**(b)** Show that the turn angle $\delta$ of the hyperbola satisfies $\sin\tfrac\delta2=\dfrac1e$ with $e=1+\dfrac{r_pV_\infty^2}{\mu_{planet}}$, and that the heliocentric velocity change has magnitude $\left\|\Delta\bar V\right\|=2V_\infty\sin\tfrac\delta2$.

**(c)** Show that the heliocentric specific-energy change is $\Delta\varepsilon_\odot=\bar V_p\cdot\Delta\bar V$. Hence, for a given $\left\|\Delta\bar V\right\|$, the energy gain is largest when $\Delta\bar V$ is parallel to $\bar V_p$. Which side of the planet must the spacecraft pass to speed up?

**(d)** For a given periapsis radius $r_p$, show that the largest heliocentric $\left\|\Delta\bar V\right\|$ achievable over all values of $V_\infty$ is $\sqrt{\mu_{planet}/r_p}$, the circular speed at $r_p$. Find $V_\infty$, $e$, and $\delta$ at which this occurs.

> [!success]- Solution
> **(a)** In the planet-centered frame the flyby is a two-body problem and energy is conserved. At the SOI (taken at infinity) the potential is zero on both sides, so $\tfrac12\left\|\bar V_\infty^+\right\|^2=\varepsilon=\tfrac12\left\|\bar V_\infty^-\right\|^2$.
>
> **(b)** On the hyperbola $r\to\infty$ at $\cos\theta_\infty=-1/e$. The incoming and outgoing asymptotes make angles $\pm\theta_\infty$ with the periapsis direction, so the velocity vector turns through $\delta=2\theta_\infty-\pi$, i.e. $\sin\tfrac\delta2=\sin\left(\theta_\infty-\tfrac\pi2\right)=-\cos\theta_\infty=\tfrac1e$. The value $e=1+r_pV_\infty^2/\mu_{planet}$ is from Problem 8(a). Since $\bar V^+-\bar V^-=\bar V_\infty^+-\bar V_\infty^-$, which is the base of an isosceles triangle with legs $V_\infty$ and apex angle $\delta$, $\left\|\Delta\bar V\right\|=2V_\infty\sin\tfrac\delta2$.
>
> **(c)** The spacecraft is at the same heliocentric position before and after, so the potential does not change and
>
> $$\Delta\varepsilon_\odot=\tfrac12\left(\left\|\bar V^+\right\|^2-\left\|\bar V^-\right\|^2\right)=\tfrac12\left(\bar V^+-\bar V^-\right)\cdot\left(\bar V^++\bar V^-\right)$$
>
> Using $\bar V^\pm=\bar V_p+\bar V_\infty^\pm$ and $\left\|\bar V_\infty^+\right\|=\left\|\bar V_\infty^-\right\|$ (so $\left(\bar V_\infty^+-\bar V_\infty^-\right)\cdot\left(\bar V_\infty^++\bar V_\infty^-\right)=0$), this reduces to $\Delta\varepsilon_\odot=\bar V_p\cdot\Delta\bar V$. For fixed $\left\|\Delta\bar V\right\|$ this is maximal when $\Delta\bar V\parallel\bar V_p$.
>
> To speed up, the spacecraft must be deflected toward the planet's direction of motion. The planet's gravity pulls the spacecraft toward it, so the spacecraft must pass **behind** the planet (trailing side), where the pull points forward along $\bar V_p$. This is the trailing/backside flyby in the lecture. Passing ahead of the planet decelerates the spacecraft.
>
> **(d)** From (b): $\left\|\Delta\bar V\right\|=\dfrac{2V_\infty}{e}=\dfrac{2V_\infty}{1+r_pV_\infty^2/\mu_{planet}}$. Let $k=r_p/\mu_{planet}$ and $g\left(V_\infty\right)=\dfrac{2V_\infty}{1+kV_\infty^2}$. Then
>
> $$g'=\frac{2\left(1+kV_\infty^2\right)-4kV_\infty^2}{\left(1+kV_\infty^2\right)^2}=\frac{2\left(1-kV_\infty^2\right)}{\left(1+kV_\infty^2\right)^2}=0\ \Rightarrow\ V_\infty=\sqrt{\frac{\mu_{planet}}{r_p}}$$
>
> This is a maximum, since $g\left(0\right)=0$, $g\to0$ as $V_\infty\to\infty$, and $g>0$ in between. At this point $e=1+kV_\infty^2=2$, $\sin\tfrac\delta2=\tfrac12\Rightarrow\delta=60^\circ$, and $g_{max}=\dfrac{2V_\infty}{2}=V_\infty=\sqrt{\mu_{planet}/r_p}$. So the maximum velocity change from one flyby equals the circular speed at the closest-approach radius: you cannot get more "free" $\Delta V$ than that from a given planet, and it is obtained at the minimum allowable $r_p$.

---

## Where each problem comes from

| Problem | Lecture section |
|---|---|
| 1 | Hohmann transfer |
| 2 | Bi-elliptic transfer, bi-parabolic limit, the $R=11.94$ and $15.88$ crossovers |
| 3 | Energy and $\Delta V$ for coplanar impulsive maneuvers (vis-viva) |
| 4 | Coplanar impulsive maneuvers, generic transfer, law of cosines on $\Delta\gamma$ |
| 5, 6, 7 | Non-coplanar maneuvers, $\Delta V=2V\sin\tfrac{\Delta i}{2}$ |
| 8 | Patched conics, phase 1 (departure) |
| 9 | Patched conics, phase 3 (arrival), miss distance $\Delta$ |
| 10 | Gravity-assisted trajectories |
