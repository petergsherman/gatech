---
title: AE6353 - Exam 2 Practice Questions
type: practice_problems
permalink: brain/ae6353-orbital-mechanics/exam1/ae6353-exam-2-practice-questions
note_type: practice-problems
course: AE6353
topic: exam 2 mixed practice
tags:
- gt
- notes/practice
- exam-prep
related:
- '[[AE6353 - Exam 2 Context]]'
- '[[AE6353 - Running Notes]]'
- '[[AE6353 - Orbital Maneuvers Practice Problems]]'
- '[[AE6353 - Orbital Perturbations Practice Problems]]'
---

# AE6353 — Exam 2 Practice Questions

Ten questions modeled on the Exam 1 archetypes and on the Exam 2 guidance in [[AE6353 - Exam 2 Context]]: a label-the-diagram question, a "what can you compute" question, ratio arithmetic, show-that derivations, a multi-part maneuver problem (the one big computation), more maneuver drills, a conceptual perturbations question, and closed-form Kepler / $f$-and-$g$ work. **No iteration is needed anywhere.** Perturbations (Q9) is conceptual only, as the professor said.

**Constants** (as used in the notes)

| Quantity | Value |
|---|---|
| Earth $\mu$ | $3.986\times10^{5}\ \text{km}^3/\text{s}^2$ |
| Earth $R_e$ | $6378\ \text{km}$ |
| Canonical Earth units | $1\ \text{DU}=6378\ \text{km}$, $1\ \text{TU}\approx807\ \text{s}$, $\mu=1\ \text{DU}^3/\text{TU}^2$ |
| GEO radius | $42{,}164\ \text{km}$ |

**How to use this.** Use the Test 2 equation sheet only, plus a calculator, as in the real exam. Show all work and box answers. Suggested points sum to 100 (the real exam will be shorter, so treat this as two sittings). Solutions are in collapsed boxes; try each part before opening them. All numeric answers were computed, not estimated.

| Q | Topic | Exam 1 archetype | Pts |
|---|---|---|---|
| 1 | Label / sketch ellipse, local frame, hodograph | P1 | 5 |
| 2 | What can you compute? (canonical units) | P2 | 8 |
| 3 | Speed-ratio problems: $e$ and orbit type | P3 | 8 |
| 4 | Show that (energy–momentum–eccentricity, hodograph) | P4 / P5 | 10 |
| 5 | LEO → GEO: Hohmann + combined plane change (multi-part) | P6 | 20 |
| 6 | Hohmann vs bi-elliptic vs bi-parabolic | — | 10 |
| 7 | Burns on an elliptical orbit | — | 10 |
| 8 | Plane changes | — | 7 |
| 9 | Perturbations (conceptual) | — | 12 |
| 10 | Closed-form Kepler time, $f$ and $g$ | — | 10 |

---

## Question 1 — Draw and label (5 pts)

**(a)** Sketch an elliptical orbit about a central body. Label: both foci, the semi-major axis $a$, the semi-minor axis $b$, the focal distance $c$, the semi-latus rectum $p$, $r_a$, $r_p$, a spacecraft with position vector $\bar r$ and velocity vector $\bar v$, the true anomaly $\theta$, the local horizontal, the local vertical, and the flight path angle $\gamma$.

**(b)** Sketch the orbital hodograph for $e=0.5$. Mark the origin, the center $\bar c_h$, the radius $R$, a point on the circle with its velocity vector $\bar v$, and the heading angle $\beta$. State $R$ and $|\bar c_h|$ in terms of $\mu$, $h$ and $e$.
![[Pasted image 20261102131520.png]]
**(c)** At a point on the orbit the angle between $\bar v$ and the local *vertical* is $72.5^\circ$. What is $\gamma$? Is the spacecraft climbing or descending if it just passed periapsis ($0<\theta<180^\circ$) at that point?

> [!success]- Solution
> **(a)** Key features that must appear: central body at **focus 1**, empty **focus 2** on the major axis at distance $2c=2ae$ from it; $a$ is half the major axis (center to $r_p$ end or $r_a$ end); $b$ is center to the end of the minor axis; $c$ is center to a focus; $r_p=a(1-e)$ is from focus 1 to the near vertex; $r_a=a(1+e)$ to the far vertex; $p$ is the focus-1 chord half-length perpendicular to the major axis (it equals $r$ at $\theta=90^\circ$); $\bar r$ runs **from the focus to the spacecraft**; $\theta$ is measured at the focus **from the periapsis direction to $\bar r$**; $\bar v$ is tangent to the orbit; the local vertical is along $\bar r$; the local horizontal is perpendicular to $\bar r$ in the orbit plane; **$\gamma$ is the angle from the local horizontal to $\bar v$** (positive when moving away from the body). Exam 1 lost points here for drawing the $\bar v$/$\gamma$/$\beta$ angles wrongly.
>
> **(b)** A circle of radius $R=\mu/h$ whose center sits at $\bar c_h=\frac{\mu e}{h}\hat q$ (so $|\bar c_h|=eR=0.5R$). For $e<1$ the origin lies **inside** the circle. $\bar v$ is drawn from the origin to a point on the circle; $\beta$ is the heading angle of $\bar v$ with $\tan\beta=\frac{\sin\theta}{e+\cos\theta}$ (measured from the $\hat q$ axis in the notes' convention).
>
> **(c)** $\gamma=90^\circ-72.5^\circ=17.5^\circ$. $\gamma>0$ means moving away from the body, i.e. **climbing**, which is what you expect for $0<\theta<180^\circ$ (from $\tan\gamma=\frac{e\sin\theta}{1+e\cos\theta}>0$).

---

## Question 2 — What can you compute? (8 pts)

A spacecraft orbits Earth. At some instant it is at $r=2$ DU with speed $v=0.9$ DU/TU.

**(a)** Which of the following can be computed from only these two magnitudes: semi-major axis, semi-latus rectum, eccentricity, specific energy, specific angular momentum, periapsis radius, period? Compute the ones you can, and explain *precisely* what is missing for the others.

**(b)** You are now told the flight path angle is $\gamma=+20^\circ$. Compute $h$, $p$, $e$, $r_p$, $r_a$ and the true anomaly $\theta$.

**(c)** Is the orbit closed? Compare $v$ with $v_c$ and $v_{esc}$ at this radius.

> [!success]- Solution
> **(a)** Only the *magnitudes* are known. Anything that depends on $\mathcal E$ alone works:
> $$
> \mathcal E=\frac{v^2}{2}-\frac{\mu}{r}=\frac{0.81}{2}-\frac12=-0.095\ \tfrac{\text{DU}^2}{\text{TU}^2},\qquad a=-\frac{\mu}{2\mathcal E}=5.263\ \text{DU}
> $$
> $$
> P=2\pi\sqrt{a^3/\mu}=75.87\ \text{TU}\approx 6.12\times10^{4}\ \text{s}\ (1020\ \text{min})
> $$
> **Not computable:** $h$, $p$, $e$, $r_p$ (and $r_a$ via $e$). The reason is that $h=rv\cos\gamma$ needs the **flight path angle** $\gamma$ (equivalently $\bar r\cdot\bar v$ or $\theta$ together with $e$); the magnitudes of $r$ and $v$ do not fix the angle between them. You do **not** need $\bar r$ and $\bar v$ in vector form and you do not need $\theta$ — only $\gamma$ (Exam 1 graders flagged both of those wrong reasons).
>
> **(b)**
> $$
> h=rv\cos\gamma=(2)(0.9)\cos20^\circ=1.6914\ \tfrac{\text{DU}^2}{\text{TU}},\qquad p=\frac{h^2}{\mu}=2.861\ \text{DU}
> $$
> $$
> e=\sqrt{1-\frac pa}=\sqrt{1-\frac{2.861}{5.263}}=0.6756
> $$
> $$
> r_p=a(1-e)=1.707\ \text{DU},\qquad r_a=a(1+e)=8.819\ \text{DU}
> $$
> $$
> \cos\theta=\frac{p/r-1}{e}=\frac{1.4305-1}{0.6756}=0.637\ \Rightarrow\ \theta=50.4^\circ
> $$
> ($\gamma>0$ means moving away from periapsis, so $\theta$ is in $(0^\circ,180^\circ)$.) Check: $\tan\gamma=\frac{e\sin\theta}{1+e\cos\theta}=0.3640=\tan20^\circ$ ✓.
>
> **(c)** $v_c=\sqrt{\mu/r}=\sqrt{1/2}=0.707$ DU/TU and $v_{esc}=\sqrt{2\mu/r}=1.000$ DU/TU. Since $0.707<0.9<1.000$, $\mathcal E<0$: the orbit is a closed **ellipse** ($v>v_c$ also tells you it is not on a circular orbit at this radius).

---

## Question 3 — Speed-ratio problems (8 pts)

Assume a spacecraft about a body with unknown $\mu$.

**(a)** At **apoapsis** the speed is $0.8$ times the local circular speed. Find $e$ and $r_a/r_p$. What orbit type is it?

**(b)** At **periapsis** the speed is $1.5$ times the local circular speed. Find $e$, state the orbit type, and find the turn angle $\delta$.

**(c)** Derive a general expression for $e$ in terms of $v_p/v_c$ at periapsis. What ratio gives a circle? A parabola? What range of $v_p/v_c$ is impossible at a periapsis?

> [!success]- Solution
> At an apsis $\gamma=0$, so $h=rv$ and $p=h^2/\mu=rv^2/\mu=r\,(v/v_c)^2$ with $v_c^2=\mu/r$.
>
> **(a)** At apoapsis $r_a=p/(1-e)$, so $1-e=p/r_a=(v_a/v_c)^2=0.64\Rightarrow$ **$e=0.36$**, elliptical. $r_a/r_p=\frac{1+e}{1-e}=\frac{1.36}{0.64}=2.125$. (Do not forget to **square** the ratio — this is the exact slip that cost points on Exam 1 P3.)
>
> **(b)** At periapsis $r_p=p/(1+e)$, so $1+e=(v_p/v_c)^2=2.25\Rightarrow$ **$e=1.25$**, **hyperbolic** (also: $1.5>\sqrt2$, so $v_p>v_{esc}$). Turn angle: $\sin(\delta/2)=1/e=0.8\Rightarrow\delta/2=53.13^\circ$, **$\delta=106.3^\circ$**.
>
> **(c)** From (b): $\boxed{e=\left(\dfrac{v_p}{v_c}\right)^2-1}$. Circle: $v_p/v_c=1$ ($e=0$). Parabola: $v_p/v_c=\sqrt2$ ($e=1$, $v_p=v_{esc}$). Ellipse for $1<v_p/v_c<\sqrt2$; hyperbola for $v_p/v_c>\sqrt2$. A ratio **below 1 is impossible at periapsis** ($e$ would be negative) — it can only occur at apoapsis. Sanity-check habit: if you ever compute $e<0$, stop and look for a squaring or sign error.

---

## Question 4 — Show that (10 pts)

**(a)** Using only $\mathcal E=-\mu/2a$, $p=h^2/\mu$ and $p=a(1-e^2)$, show that
$$
e^2=1+\frac{2\mathcal E h^2}{\mu^2}.
$$
Then use this to state what the sign of $\mathcal E$ tells you about $e$.

**(b)** Starting from the perifocal velocity on the equation sheet, show that the speeds at periapsis and apoapsis are $v_p=\frac{\mu}{h}(1+e)$ and $v_a=\frac{\mu}{h}(1-e)$, and hence that $v_p/v_a=r_a/r_p$.

**(c)** Using $R=\mu/h$ and $\bar c_h=\frac{\mu e}{h}\hat q$, show that the origin of the hodograph lies inside the circle if and only if the orbit is an ellipse. What happens to the origin's position for a parabola and a hyperbola?

> [!success]- Solution
> **(a)** $h^2=\mu p=\mu a(1-e^2)$, so
> $$
> \frac{2\mathcal E h^2}{\mu^2}=2\left(-\frac{\mu}{2a}\right)\frac{\mu a(1-e^2)}{\mu^2}=-(1-e^2)
> $$
> hence $e^2=1+\dfrac{2\mathcal Eh^2}{\mu^2}$. $\mathcal E<0\Rightarrow e<1$ (ellipse), $\mathcal E=0\Rightarrow e=1$ (parabola), $\mathcal E>0\Rightarrow e>1$ (hyperbola).
>
> **(b)** $\bar v=\left(-\frac\mu h\sin\theta\right)\hat p+\frac\mu h(e+\cos\theta)\hat q$. At $\theta=0$: $\bar v=\frac\mu h(e+1)\hat q$, so $v_p=\frac\mu h(1+e)$. At $\theta=\pi$: $\bar v=\frac\mu h(e-1)\hat q$, so $v_a=\frac\mu h(1-e)$ (magnitude; for $e<1$). Then
> $$
> \frac{v_p}{v_a}=\frac{1+e}{1-e}=\frac{r_a}{r_p}
> $$
> using $r_a/r_p=\frac{a(1+e)}{a(1-e)}$. This is the same as $h=r_pv_p=r_av_a$ ✓.
>
> **(c)** The distance from the hodograph center to the origin is $|\bar c_h|=eR$. The origin is inside the circle iff $|\bar c_h|<R\iff e<1$ (ellipse; circular orbit $e=0$ puts the origin at the center). For a **parabola** $|\bar c_h|=R$ — the origin is **on** the circle (the circle passes through zero velocity, i.e. $v\to0$ at infinity, matching $v_\infty=0$). For a **hyperbola** $e>1$, the origin is **outside** the circle, and only the arc with $1+e\cos\theta>0$ is traced; the tangent lines from the origin give the asymptote directions of the velocity.

---

## Question 5 — LEO → GEO transfer with a plane change (20 pts)

A spacecraft is in a circular Earth orbit at **300 km altitude** with inclination $28.5^\circ$. It must reach a **circular geostationary orbit** ($r=42{,}164$ km, inclination $0^\circ$) using a Hohmann-type transfer in the same plane first (parts a–c), and then consider combining the plane change with the apogee burn (parts d–e).

**(a)** Find $r_1$, the circular speeds $V_1$ and $V_2$, and the transfer orbit's $a_t$ and $e_t$.

**(b)** Find $\Delta V_1$ at perigee, $\Delta V_2$ at apogee (coplanar), and the total.

**(c)** Find the time of flight.

**(d)** Now suppose the plane change of $\Delta i=28.5^\circ$ is combined with the second burn. Find that burn's $\Delta V$ and the new total.

**(e)** Compare with doing the plane change as a *separate* pure-rotation burn (i) at GEO and (ii) at the initial LEO. Which strategy is cheapest and why?

**(f)** Sketch the transfer ellipse between the two circles, marking $\Delta V_1$, $\Delta V_2$, $r_p$, $r_a$ and the line of nodes where the plane change occurs.

> [!success]- Solution
> **(a)** $r_1=6378+300=6678$ km.
> $$
> V_1=\sqrt{\mu/r_1}=7.726\ \tfrac{\text{km}}{\text{s}},\qquad V_2=\sqrt{\mu/r_2}=3.075\ \tfrac{\text{km}}{\text{s}}
> $$
> $$
> a_t=\frac{r_1+r_2}{2}=24{,}421\ \text{km},\qquad e_t=\frac{r_2-r_1}{r_2+r_1}=0.7265
> $$
>
> **(b)** Vis-viva on the transfer ellipse: $V_{tp}=\sqrt{\mu(2/r_1-1/a_t)}=10.152$ km/s and $V_{ta}=\sqrt{\mu(2/r_2-1/a_t)}=1.608$ km/s. Both burns are tangent ($\gamma=0$), so
> $$
> \Delta V_1=V_{tp}-V_1=\mathbf{2.426\ km/s},\qquad \Delta V_2=V_2-V_{ta}=\mathbf{1.467\ km/s}
> $$
> $$
> \Delta V_{tot}=3.893\ \text{km/s}
> $$
> (Equivalent closed form with $R=r_2/r_1=6.314$: $\Delta V_1=V_1(\sqrt{2R/(1+R)}-1)$, $\Delta V_2=\frac{V_1}{\sqrt R}(1-\sqrt{2/(1+R)})$.)
>
> **(c)** Half the transfer period: $\text{ToF}=\pi\sqrt{a_t^3/\mu}=18{,}990\ \text{s}=\mathbf{5.28\ hr}$.
>
> **(d)** At apogee the transfer speed is $V_{ta}=1.608$ km/s and the target speed is $V_2=3.075$ km/s, and the velocity vectors differ by $\Delta i=28.5^\circ$. Law of cosines:
> $$
> \Delta V_2'=\sqrt{V_{ta}^2+V_2^2-2V_{ta}V_2\cos\Delta i}=\mathbf{1.830\ km/s}
> $$
> New total: $2.426+1.830=\mathbf{4.256\ km/s}$.
>
> **(e)** Pure plane change $\Delta V=2V\sin(\Delta i/2)$:
> - (i) at GEO: $2(3.075)\sin14.25^\circ=1.514$ km/s → total $=3.893+1.514=\mathbf{5.406}$ km/s.
> - (ii) at LEO: $2(7.726)\sin14.25^\circ=3.803$ km/s (far worse).
>
> The **combined burn (4.256 km/s)** is cheapest — it saves $1.467+1.514-1.830=1.150$ km/s relative to separate burns at GEO. The plane change is cheapest where the speed is **lowest** (apogee), because $\Delta V\propto V$; and combining it with the speed-up burn exploits the vector addition (the combined $\Delta V$ is smaller than the sum of the parts by the triangle inequality). Note the plane change at apogee must occur at a **node**, so the transfer line of apsides must lie along the line of nodes.
>
> **(f)** Sketch checklist: inner circle ($r_1$), outer circle ($r_2$), tangent ellipse with perigee on the inner circle and apogee on the outer; $\Delta V_1$ tangent-forward at perigee; $\Delta V_2$ at apogee drawn as a vector triangle with $V_{ta}$, $V_2$, rotated by $28.5^\circ$ out of plane; line of nodes (line of apsides) shown through both burn points.

---

## Question 6 — Hohmann vs bi-elliptic vs bi-parabolic (10 pts)

Work in units of the inner-orbit circular speed $V_1$ (so $r_1=1$, $\mu=1$). Consider radius ratios $R=r_2/r_1$.

**(a)** For $R=5$ and for $R=20$, compute the Hohmann total $\Delta V/V_1$ and the bi-parabolic total (use the sheet's formula). Which is better in each case?

**(b)** For $R=20$, compute the bi-elliptic total for $r_b=40\,r_1$ and for $r_b=100\,r_1$. How do they compare with Hohmann and bi-parabolic? What is the price of the bi-elliptic transfer, even when it saves $\Delta V$?

**(c)** State the crossover ratios and explain in one or two sentences why a three-burn transfer can beat a two-burn one.

> [!success]- Solution
> **(a)** Hohmann: $\dfrac{\Delta V}{V_1}=\left(\sqrt{\tfrac{2R}{1+R}}-1\right)+\dfrac1{\sqrt R}\left(1-\sqrt{\tfrac2{1+R}}\right)$. Bi-parabolic (sheet): $(\sqrt2-1)(1+1/\sqrt R)$.
>
> | $R$ | Hohmann | Bi-parabolic | Better |
> |---|---|---|---|
> | 5 | **0.4800** | 0.5995 | Hohmann |
> | 20 | 0.5347 | **0.5068** | Bi-parabolic |
>
> **(b)** Bi-elliptic burns (in $V_1$ units; corrected $\Delta V_2$ with the first-ellipse speed $\sqrt{2(\mu/r_b+\varepsilon_{t1})}$):
>
> | $r_b/r_1$ | $\Delta V_1$ | $\Delta V_2$ | $\Delta V_3$ | Total |
> |---|---|---|---|---|
> | 40 | 0.3969 | 0.0942 | 0.0346 | **0.5256** |
> | 100 | 0.4072 | 0.0437 | 0.0651 | **0.5159** |
>
> Both beat Hohmann (0.5347) at $R=20$ and sit between Hohmann and the bi-parabolic limit (0.5068), approaching it as $r_b\to\infty$. The price is **time of flight**: the transfer takes two half-periods of very large ellipses (potentially many times longer than the Hohmann), plus an extra burn and navigation burden.
>
> **(c)** Hohmann is best for $R<11.94$; bi-parabolic beats Hohmann for $R>11.94$; **some** bi-elliptic beats Hohmann for $R\gtrsim15.6$ (the lecture writes 15.88; see [[AE6353 - Exam 2 Context]] errata). A third burn can help because the middle burn happens at $r_b$, where the speed is tiny, so reshaping the orbit there (raising the periapsis from $r_1$ up to $r_2$) costs very little. The price is that the first burn must be larger to reach the far-out apoapsis, which only pays off when $R$ is large.

---

## Question 7 — Burns on an elliptical orbit (10 pts)

A spacecraft is in an Earth orbit with $r_p=7000$ km and $r_a=20{,}000$ km.

**(a)** Find $a$, $e$, the period, and the periapsis speed.

**(b)** A tangential burn at periapsis raises the apoapsis to $40{,}000$ km. Find $\Delta V$, the new $a$, $e$, and period.

**(c)** At the new apoapsis a second tangential burn circularizes the orbit at $40{,}000$ km. Find that $\Delta V$ and the total.

**(d)** For the same $\Delta V$, compare the *energy* change per unit mass if the burn were applied at the original apoapsis instead of at periapsis. What does this say about where to burn?

> [!success]- Solution
> **(a)** $a=\frac{7000+20000}2=13{,}500$ km, $e=\frac{20000-7000}{27000}=0.4815$, $P=2\pi\sqrt{a^3/\mu}=4.336$ hr, $v_p=\sqrt{\mu(2/r_p-1/a)}=9.185$ km/s.
>
> **(b)** New orbit: $a_1=\frac{7000+40000}2=23{,}500$ km, $e_1=\frac{40000-7000}{47000}=0.7021$, $P_1=9.959$ hr. New periapsis speed $v_{p1}=\sqrt{\mu(2/7000-1/23500)}=9.845$ km/s, so
> $$
> \Delta V_1=9.845-9.185=\mathbf{0.660\ km/s}
> $$
> **(c)** Apoapsis speed on the new orbit $v_{a1}=\sqrt{\mu(2/40000-1/23500)}=1.723$ km/s; circular speed there $\sqrt{\mu/40000}=3.157$ km/s, so
> $$
> \Delta V_2=3.157-1.723=\mathbf{1.434\ km/s},\qquad \Delta V_{tot}=\mathbf{2.094\ km/s}
> $$
> **(d)** The specific energy change is $\delta\mathcal E\approx v\,\delta v$ (for a tangential burn). With $\delta v=0.660$ km/s: at periapsis ($v_p=9.185$) $\delta\mathcal E\approx6.06$ km²/s²; at the original apoapsis ($v_a=3.215$) $\delta\mathcal E\approx2.12$ km²/s². The same $\Delta V$ buys **about 3× more energy at periapsis** — so to raise the apoapsis, burn at periapsis (and, symmetrically, to raise the periapsis, burn at apoapsis). This is the Oberth effect.

---

## Question 8 — Plane changes (7 pts)

**(a)** Show that a pure inclination change $\Delta i$ at constant speed $V$ costs $\Delta V=2V\sin(\Delta i/2)$.

**(b)** A satellite is in a circular orbit at 500 km altitude. Compute $\Delta V$ for $\Delta i=15^\circ$ and for $\Delta i=60^\circ$. What is special about $60^\circ$?

**(c)** For a large $\Delta i$ at a high orbit, explain qualitatively why an engineer might consider boosting to a higher apoapsis first, doing the plane change there, and then coming back. What must be true for that to pay off?

> [!success]- Solution
> **(a)** The initial and final velocity vectors both have magnitude $V$ and differ in direction by $\Delta i$, forming an isosceles triangle with apex angle $\Delta i$. Law of cosines:
> $$
> \Delta V^2=V^2+V^2-2V^2\cos\Delta i=2V^2(1-\cos\Delta i)=4V^2\sin^2\tfrac{\Delta i}{2}\ \Rightarrow\ \Delta V=2V\sin\tfrac{\Delta i}{2}
> $$
> (the burn is applied at a node; $\Delta\bar V$ is the base of the triangle, mostly normal to the orbit plane with a small component opposite to $\bar v$).
>
> **(b)** $r=6878$ km, $V=\sqrt{\mu/r}=7.613$ km/s. $\Delta i=15^\circ$: $\Delta V=\mathbf{1.987}$ km/s. $\Delta i=60^\circ$: $2\sin30^\circ=1\Rightarrow\Delta V=V=\mathbf{7.613}$ km/s — a $60^\circ$ plane change costs as much as the orbital speed itself.
>
> **(c)** Since $\Delta V\propto V$, doing the turn where $V$ is small (high apoapsis) is cheaper per degree. It pays off only if the cost of the two extra in-plane burns (up and back down) is less than the saving; that is the **three-impulse plane-change** idea, favorable for large $\Delta i$ and large apoapsis radius ratio, analogous to the bi-elliptic transfer's advantage at large $R$. (See [[AE6353 - Orbital Maneuvers Practice Problems]] Problem 7.)

---

## Question 9 — Perturbations (conceptual) (12 pts)

Answer in complete sentences. No equations are required, though you may cite the equation sheet.

**(a)** Define the RTN frame used for perturbations. How is a perturbing acceleration decomposed? Is the tangential direction always along the velocity?

**(b)** A satellite in a *highly eccentric* orbit is subject only to atmospheric drag. Describe the long-term changes in its semi-major axis, eccentricity and orbit plane. Why does a decaying satellite *speed up* even though drag opposes its motion?

**(c)** Explain the physical origin of $J_2$ and its main secular effect on the orbit that we derived. How does the effect depend on inclination (prograde, polar, retrograde)? What condition defines a sun-synchronous orbit and why must it be retrograde?

**(d)** Third-body perturbations: write in words what the perturbing acceleration represents (the two terms), and say how its size scales with the distance to the third body and with the satellite's distance from its primary. Which is a larger concern for a GEO satellite than for a LEO satellite, and why?

**(e)** From the Gauss variational equations, which components of a perturbing force can change inclination and node, and at what points in the orbit is each most effective?

> [!success]- Solution (model answers)
> **(a)** The RTN (a.k.a. LVLH) frame is centered on the spacecraft: $\hat e_r=\bar r/r$ (radial), $\hat e_n=\bar h/h$ (normal to the orbit plane), and $\hat e_t=\hat e_n\times\hat e_r$ (in-plane, perpendicular to $\hat e_r$, pointing roughly forward). A perturbing acceleration is written $\bar F=R\hat e_r+T\hat e_t+N\hat e_n$. $\hat e_t$ is the *transverse* direction; it equals the velocity direction **only for circular orbits** (for an eccentric orbit $\bar v$ has a radial component).
>
> **(b)** Drag removes energy, so $a$ decreases ($\dot a=-\sqrt{\mu a}\,\rho/\beta<0$). Averaged over an orbit $\dot e<0$ as well: drag acts most strongly near periapsis (highest density and speed), so the **apoapsis falls much faster than the periapsis** and the orbit **circularizes** while shrinking; eventually the satellite reenters. Drag acts in the orbit plane ($N=0$), so it doesn't change $i$ or $\Omega$. A decaying satellite speeds up because circular (or mean) speed increases as the orbit shrinks ($v_c\propto r^{-1/2}$); for a near-circular orbit $\mathcal E=-\mu/2r$, so as drag removes energy the radius shrinks, the potential energy drops by *twice* the total energy lost, and the kinetic energy rises by exactly the energy lost.
>
> **(c)** $J_2$ is the dominant zonal harmonic of the gravity field and is caused by Earth's **equatorial bulge (oblateness)**: extra mass at the equator pulls the satellite toward the equatorial plane and breaks the spherical symmetry. The derived secular effect is **nodal regression**: $\bar{\dot\Omega}=-\frac32nJ_2(R_e/p)^2\cos i$. For **prograde** ($i<90^\circ$) orbits the node drifts **westward** ($\dot\Omega<0$); for **polar** orbits ($i=90^\circ$) $\cos i=0$ and there is no drift; for **retrograde** orbits ($i>90^\circ$) the node drifts **eastward**. The effect is larger for low altitude / small $p$. A **sun-synchronous** orbit chooses $i$ so that $\bar{\dot\Omega}$ equals the Earth's mean motion about the Sun ($\approx+0.986^\circ$/day eastward), keeping the orbit plane at a roughly constant angle to the Sun-line. A positive $\dot\Omega$ requires $\cos i<0$, i.e. $i>90^\circ$ (typically $\sim97$–$99^\circ$ for LEO), so the orbit is **retrograde**.
>
> **(d)** The acceleration is $\sum_j\mu_j\left(\frac{\bar r_{sj}}{r_{sj}^3}-\frac{\bar r_{1j}}{r_{1j}^3}\right)$: the **direct** pull of the third body on the satellite minus the **indirect** pull on the primary (needed because the primary itself accelerates toward the third body and we are working in the primary-centered frame). The difference is a *differential (tidal)* acceleration, of order $\mu_jr/R^3$ where $r$ is the satellite's distance from the primary and $R$ the primary–third-body distance. It grows linearly with $r$, with the third body's mass (via $\mu_j$), and falls as $1/R^3$. Hence it matters far more for **GEO** (larger $r$) than for LEO, where the two-body term and $J_2$ dominate; this is why GEO satellites need station-keeping against lunar and solar effects.
>
> **(e)** Only the **normal** component $N$ changes $i$ and $\Omega$ (in-plane $R$ and $T$ change $a$, $e$ and the apsidal orientation). Inclination: $di/dt\propto N\cos(\omega+\theta)$ (note: the sheet prints $\sin$; the correct dependence is cosine), most effective at the **nodes** ($\omega+\theta=0^\circ$ or $180^\circ$). Node: $\dot\Omega\propto N\sin(\omega+\theta)/\sin i$, most effective at **maximum latitude** ($\omega+\theta=90^\circ$ or $270^\circ$). This lines up with the maneuver result that inclination-only plane changes are done at a node.

---

## Question 10 — Closed-form time of flight and $f,g$ (10 pts)

**(a)** An Earth satellite has perigee altitude $500$ km and $e=0.3$. Find $a$, $n$ and the period. How long does it take to go from true anomaly $\theta_1=250^\circ$ to $\theta_2=40^\circ$ (passing through periapsis once)? Give the answer in seconds and as a fraction of the period.

**(b)** In the universal-variable formulation, how does the sign of $z=\chi^2/a$ identify the conic? What is $z$ in terms of $\Delta E$ for an ellipse?

**(c)** For a certain propagation interval you are given $f=0.8$, $g=500$ s and $\dot f=-3\times10^{-4}$ s$^{-1}$. Find $\dot g$ without any new geometry.

**(d)** A spacecraft is in a circular orbit of radius $7000$ km. Over $\Delta\theta=60^\circ$ the Lagrange coefficients are $f=0.5$ and $g=803.4$ s. Given $\bar r_1=[7000,0,0]$ km and $\bar r_2=[3500,6062.2,0]$ km, find $\bar v_1$. Does the result make sense?

**(e)** One sentence each: what are the inputs and outputs of Lambert's problem, why are there two solutions for a given pair of position vectors, and why does solving it require iteration?

> [!success]- Solution
> **(a)** $r_p=6378+500=6878$ km, so $a=\frac{r_p}{1-e}=9825.7$ km, $n=\sqrt{\mu/a^3}=6.482\times10^{-4}$ s$^{-1}$, $P=2\pi/n=9693$ s ($2.69$ hr).
>
> Eccentric anomalies from $\tan\frac E2=\sqrt{\frac{1-e}{1+e}}\tan\frac\theta2$ (choose the branch in $[0,2\pi)$): $\theta_1=250^\circ\Rightarrow E_1=267.3^\circ=4.6655$ rad; $\theta_2=40^\circ\Rightarrow E_2=29.91^\circ=0.5220$ rad. Mean anomalies $M=E-e\sin E$: $M_1=4.9652$, $M_2=0.3724$. Passing through periapsis once adds $2\pi$:
> $$
> \Delta t=\frac{2\pi+M_2-M_1}{n}=\frac{1.6904}{6.482\times10^{-4}}=\mathbf{2608\ s\ (43.5\ min)}
> $$
> which is $0.269$ of the period. (Check: $(2\pi-M_1)/n+M_2/n=2608$ s ✓.)
>
> **(b)** $z>0$: ellipse; $z=0$: parabola; $z<0$: hyperbola. For an ellipse $\chi=\sqrt a\,\Delta E$, so $z=\chi^2/a=(\Delta E)^2$.
>
> **(c)** $f\dot g-\dot fg=1\Rightarrow\dot g=\dfrac{1+\dot fg}{f}=\dfrac{1+(-3\times10^{-4})(500)}{0.8}=\dfrac{0.85}{0.8}=\mathbf{1.0625}$.
>
> **(d)** $\bar r_2=f\bar r_1+g\bar v_1\Rightarrow\bar v_1=\dfrac{\bar r_2-f\bar r_1}{g}=\dfrac{[3500-3500,\ 6062.2,\ 0]}{803.4}=\mathbf{[0,\ 7.546,\ 0]\ km/s}$. It matches the circular speed $\sqrt{\mu/7000}=7.546$ km/s and is purely tangential, as it must be for a circular orbit starting at $+x$. ✓
>
> **(e)** Inputs: two position vectors $\bar r_1,\bar r_2$, the time of flight $\Delta t$, and the direction of motion; outputs: the velocities $\bar v_1,\bar v_2$ (hence the orbit). Two solutions exist because $\cos\Delta\theta=\frac{\bar r_1\cdot\bar r_2}{r_1r_2}$ is quadrant-ambiguous: the "short way" ($0<\Delta\theta<\pi$) and the "long way" ($\pi<\Delta\theta<2\pi$) both connect the points, so direction must be specified. It needs iteration because the unknown ($p$ or $z$) enters the time of flight through a transcendental relation that cannot be inverted in closed form, so you guess, compute $\Delta t$, and adjust (Newton–Raphson or bisection). **You will not be asked to run that iteration on the exam.**

---

## Answer key at a glance

| Q | Key results |
|---|---|
| 1 | $\gamma=17.5^\circ$ climbing; $R=\mu/h$, $|\bar c_h|=eR$ |
| 2 | $\mathcal E=-0.095$, $a=5.263$ DU; needs $\gamma$ for $h,p,e,r_p$; with $\gamma=20^\circ$: $e=0.676$, $\theta=50.4^\circ$ |
| 3 | (a) $e=0.36$; (b) $e=1.25$, $\delta=106.3^\circ$; (c) $e=(v_p/v_c)^2-1$ |
| 4 | $e^2=1+2\mathcal Eh^2/\mu^2$; $v_{p,a}=\frac\mu h(1\pm e)$; origin inside circle iff $e<1$ |
| 5 | $\Delta V_1=2.426$, $\Delta V_2=1.467$, total $3.893$ km/s; ToF $5.28$ hr; combined: $1.830$ / $4.256$ km/s |
| 6 | $R=5$: 0.480 vs 0.599; $R=20$: Hohmann 0.535, bi-parabolic 0.507, bi-elliptic 0.526 ($r_b=40r_1$), 0.516 ($100r_1$) |
| 7 | $\Delta V_1=0.660$, $\Delta V_2=1.434$, total $2.094$ km/s; same $\Delta V$ gives ~3× more energy at periapsis |
| 8 | $\Delta V=1.987$ km/s ($15^\circ$), $7.613$ km/s ($60^\circ$, equals $V$) |
| 9 | Conceptual: drag → $a\downarrow$, $e\downarrow$; $J_2$ → nodal regression ($\cos i$); sun-sync retrograde; third body: direct − indirect |
| 10 | $\Delta t=2608$ s (0.269 P); $\dot g=1.0625$; $\bar v_1=[0,7.546,0]$ km/s |