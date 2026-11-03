---
note_type: refined-lecture
course: AE6353
lecture_date: 2026-10-28
source_pdf: '[[10-28-2026 - om rough notes.pdf]]'
tags:
- gt
- notes/refined
permalink: brain/ae6353-orbital-mechanics/refined-notes/2026-10-28-refined-notes
---

# AE6353 — Lecture 2026-10-28

### Lambert's problem (Gauss's problem)

Given two position vectors ($\bar r_1$ and $\bar r_2$) and the elapsed time, $\Delta t$, find the orbit that matches the boundary conditions.

If $\bar r_1=\bar r\left(t_1\right)$ and $\bar r_2=\bar r\left(t_1+\Delta t\right)$ are not colinear, they define a plane.

Let $\Delta\theta = \theta_2-\theta_1$ be the difference in true anomaly between $\bar r_1$ and $\bar r_2$

$$
\cos\left(\Delta\theta\right) = \frac{\bar r_1\cdot\bar r_2}{\left|\bar r_1\right|\left|\bar r_2\right|}
$$

<span style="color:red">↑ quadrant ambiguous</span>

for any pair $\bar r_1$ and $\bar r_2$, two possible solutions

1) short way $\quad 0<\Delta\theta<\pi$
2) long way $\quad \pi<\Delta\theta<2\pi$

Also need specified direction of motion.

Premise: Given: $\bar r_1,\ \bar r_2,\ \Delta t$, direction

Find: $\bar v_1$ or $\bar v_2$

Solutions usually make use of the $f$ and $g$ functions.

$$
\bar r_2 = f\bar r_1+g\bar v_1 \qquad \bar v_2 = \dot f\bar r_1+\dot g\bar v_1 \qquad f\dot g-\dot fg=1
$$

$$
\downarrow
$$

$$
\bar v_1 = \frac{1}{g}\left[\bar r_2-f\bar r_1\right] \qquad \bar v_2 = \dot f\bar r_1+\dot g\left[\frac{1}{g}\left(\bar r_2-f\bar r_1\right)\right]
$$

$$
\bar v_2 = \frac{1}{g}\left(\dot g\bar r_2-\bar r_1\right)
$$

We can write $f,g,\dot f,\dot g$ in terms of $\Delta\theta,\ \Delta E,\ \chi,\ \dots$

$\Rightarrow$ $\bar r_1,\ \bar r_2,\ \Delta\theta,\ \Delta t$ knowns

$p,\ a,\ \Delta E,\ \dots$ unknowns

$$
f = 1-\frac{r_2}{p}\left(1-\cos\left(\Delta\theta\right)\right) = 1-\frac{a}{r_1}\left(1-\cos\left(\Delta E\right)\right) = 1-\frac{\chi^2}{r_1}C
$$

$$
\vdots
$$

Four equations for $f,g,\dot f,\dot g$ (one is redundant)

3 independent equations and 3 unknowns...

### Methodology

1) express all unknowns in terms of a single variable
2) Solve for $\Delta t$ using variable from #1
3) adjust variable from #1 to get $\Delta t$ to match given value
4) iterate...

### Method #1: Iterate on semi-latus rectum ("p-iteration")

$$
f(p) = 1-\frac{r_2}{p}\left(1-\cos\left(\Delta\theta\right)\right)
$$

$$
\dot f(p) = \sqrt{\frac{\mu}{p}}\tan\left(\frac{\Delta\theta}{2}\right)\left(\frac{1-\cos\left(\Delta\theta\right)}{p}-\frac{1}{r_1}-\frac{1}{r_2}\right)
$$

$$
g(p) = \frac{r_1r_2}{\sqrt{\mu p}}\sin\left(\Delta\theta\right)
$$

a little algebra that is omitted...

$$
a(p) = \frac{mkp}{\left(2m-l^2\right)p^2+2klp-k^2} \qquad \text{where } \begin{aligned} k &= r_1r_2\left(1-\cos\left(\Delta\theta\right)\right)\\ l &= r_1+r_2\\ m &= r_1r_2\left(1+\cos\left(\Delta\theta\right)\right)\end{aligned}
$$

if $a>0$:

$$
\sin\left(\Delta E\right) = -\frac{r_1r_2\dot f}{\sqrt{\mu a}} \qquad\qquad \cos\left(\Delta E\right) = 1-\frac{r_1}{a}\left(1-f\right)
$$

$$
\Delta t = g+\sqrt{\frac{a^3}{\mu}}\left(\Delta E-\sin\left(\Delta E\right)\right)
$$

if $a<0$:

$$
\cosh\left(\Delta F\right) = 1-\frac{r_1}{a}\left(1-f\right)
$$

$$
\Delta t = g+\sqrt{\frac{\left(-a\right)^3}{\mu}}\left(\sinh\left(\Delta F\right)-\Delta F\right)
$$

Procedure:

1) guess $p$ $\rightarrow$ 2) Compute $a(p)$ $\rightarrow$ 3) Compute $\Delta t$ $\rightarrow$ 4) check $\Delta t\approx\Delta t_{given}$

![[2026-10-28 fig1.svg]]

$$
p_i = \frac{k}{l+\sqrt{2m}} \qquad\qquad p_{ii} = \frac{k}{l-\sqrt{2m}}
$$

to update $p$, we can use Newton-Raphson

$$
p_{n+1} = p_n+\frac{\Delta t-\Delta t_n}{\dfrac{dt}{dp}}
$$

How to get $\dfrac{dt}{dp}$ ? look at $\Delta t = g+\sqrt{\dfrac{a^3}{\mu}}\left(\Delta E-\sin\left(\Delta E\right)\right)$

$$
\frac{dt}{dp} = -\frac{g}{2p}-\frac{3}{2}a\left(t-g\right)\left(\frac{k^2+2\left(m-l^2\right)p^2}{mkp^2}\right)+\sqrt{\frac{a^3}{\mu}}\,\frac{2k\sin\left(\Delta E\right)}{p\left(k-lp\right)}
$$

$$
\frac{dt}{dp} = -\frac{g}{2p}-\frac{3}{2}a\left(t-g\right)\left(\frac{k^2+2\left(m-l^2\right)p^2}{mkp^2}\right)+\sqrt{\frac{\left(-a\right)^3}{\mu}}\,\frac{2k\sinh\left(\Delta F\right)}{p\left(k-lp\right)}
$$

### Method #2: Iterate on Universal variable $z$

$$
\text{①}\quad f = 1-\frac{\chi^2}{r_1}C = 1-\frac{r_2}{p}\left(1-\cos\left(\Delta\theta\right)\right)
$$

$$
\text{②}\quad g = \Delta t-\frac{\chi^3}{\sqrt\mu}S
$$

$$
\text{③}\quad \dot f = -\frac{\sqrt\mu}{r_1r_2}\chi\left(1-zS\right) = \sqrt{\frac{\mu}{p}}\,\frac{1-\cos\left(\Delta\theta\right)}{\sin\left(\Delta\theta\right)}\left[\frac{1-\cos\left(\Delta\theta\right)}{p}-\frac{1}{r_1}-\frac{1}{r_2}\right]
$$

$$
\text{④}\quad \dot g = 1-\frac{\chi^2}{r_2}C
$$

from ① $\Rightarrow$ $\chi = \sqrt{\dfrac{r_1r_2\left(1-\cos\left(\Delta\theta\right)\right)}{pC}}$ $\Rightarrow$ into ③ and simplify

$$
\underbrace{r_1r_2\left(\frac{1-\cos\left(\Delta\theta\right)}{p}\right)}_{y} = r_1+r_2-\underbrace{\frac{\sqrt{r_1r_2}\,\sin\left(\Delta\theta\right)}{\sqrt{1-\cos\left(\Delta\theta\right)}}}_{A}\left(\frac{1-zS}{\sqrt C}\right) \qquad \text{⑤}
$$

$$
y = r_1+r_2-A\,\frac{\left(1-zS\right)}{\sqrt C} \qquad \text{⑥}
$$

from ⑤ $\Rightarrow$ $\chi=\sqrt{\dfrac{y}{C}}$ ⑦ $\qquad\Longrightarrow$ Back into ②

$$
\sqrt\mu\,\Delta t = \chi^3S+A\sqrt y \qquad \text{⑧} \qquad \leftarrow\ \Delta t\ \text{from } z \text{ or } \chi
$$

Procedure:

1) Pick trial value for $z$
2) evaluate $C$ and $S$
3) Compute $y$ from ⑥
4) Compute $\chi=\sqrt{y/C}$
5) Compute $\Delta t$ from ⑧
6) check if $\Delta t\approx\Delta t_{given}$
7) iterate...

![[2026-10-28 fig2.svg]]

$$
z = \frac{\chi^2}{a}\ \begin{cases}>0 & \text{ellipse}\\ =0 & \text{parabola}\\ <0 & \text{hyperbola}\end{cases}
$$

There are many ways to solve this. The first is Newton-Raphson...

$$
z_{n+1} = z_n+\frac{\Delta t-\Delta t_n}{\dfrac{dt}{dz}}
$$

Using Newton-Raphson you could do: $\dfrac{dt}{dz} = \dfrac{dt}{d\chi}\dfrac{d\chi}{dz}$

instead:

$$
\sqrt\mu\,\Delta t = \chi^3S+A\sqrt y
$$

$$
\sqrt\mu\,\frac{dt}{dz} = \left(3\chi^2\frac{d\chi}{dz}\right)S+\chi^3\frac{dS}{dz}+\frac{A}{2}\left(\frac{1}{\sqrt y}\right)\left(\frac{dy}{dz}\right)
$$

$$
C' = \frac{dC}{dz} = \frac{1}{2z}\left(1-\textcolor{purple}{z}S-2C\right) = \sum_{k=0}^{\infty}\frac{\left(k+1\right)z^k}{\left(4+2k\right)!}
$$

$$
S' = \frac{dS}{dz} = \frac{1}{2z}\left(C-3S\right) = \sum_{k=0}^{\infty}\frac{\left(k+1\right)z^k}{\left(5+2k\right)!}
$$

To get:

$$
\sqrt\mu\,\frac{dt}{dz} = \chi^3\left(S'-\frac{3SC'}{\textcolor{purple}{2}C}\right)+\frac{A}{8}\left(\frac{3S\sqrt y}{C}+\frac{A}{\chi}\right)
$$

### Second Method: Bisection Method

![[2026-10-28 fig3.svg]]

$z_{up}=4\pi^2$

$z_{low}$ = sufficiently small number

guess $z_n=0$ at $k=0$

Compute $\Delta t_k$ $\quad$ if $\Delta t_k<\Delta t$ $\rightarrow$ $z_{low}=z_k$

$\qquad\qquad\qquad\qquad$ if $\Delta t_k>\Delta t$ $\rightarrow$ $z_{up}=z_k$

$$
k=k+1
$$

$$
z_k = \frac{z_{low}+z_{up}}{2} \qquad \dots\ \text{iterate while } \left|\Delta t-\Delta t_k\right|>\text{tolerance}
$$

### Orbital Maneuvers

We use maneuvers to intentionally change the trajectory of a spacecraft.

This is typically achieved using a rocket engine to expell propellant, etc...

We classify maneuvers based on duration and direction.

1. duration: short maneuvers are sometimes called impulsive maneuvers

    $\rightarrow$ maneuver happens quick enough you dont need to consider how the force changes with time.

$$
\int F\,dt\approx F\Delta t \ \rightarrow\ \Delta\bar V = \bar F\,\frac{\Delta t}{m}
$$

long maneuvers are typically associate with low thrust systems, though sometimes occur with high thrust systems for large $\Delta V$ maneuvers

2. direction: Does the maneuver change the orbital plane?

    $\rightarrow$ coplanar or non-coplanar

### Coplanar impulsive maneuvers

Consider a transfer between two coplanar circular orbits.

![[2026-10-28 fig4.svg]]

require: $\begin{matrix} r_a\geq r_2\\ r_p\leq r_1\end{matrix}$ $\Bigg\}$ $\rightarrow$ must intersect both orbits.

Finding the $\Delta V$ for a generic coplanar transfer between two circular orbits.

Suppose we have a transfer with $a_t$ and $e_t$

$$
\varepsilon_t = -\frac{\mu}{2a_t} \qquad\qquad h_t = \sqrt{\mu p_t} = \sqrt{\mu\left(a_t\left(1-e_t^2\right)\right)}
$$

The initial and final orbits are circular:

$$
V_1 = \sqrt{\frac{\mu}{r_1}} \qquad\qquad V_2 = \sqrt{\frac{\mu}{r_2}}
$$

The transfer orbit speed at $r_1$ can be found by the vis-viva

$$
\varepsilon_t = \frac{V_{t1}^2}{2}-\frac{\mu}{r_1} \ \rightarrow\ V_{t1} = \sqrt{2\left(\frac{\mu}{r_1}+\varepsilon_t\right)}
$$

But $\bar V_1$ and $\bar V_{t1}$ are not generally colinear, so we must account for direction

We need the flight path angle for each orbit.

$$
h_1 = r_1V_1\cos\left(\gamma_1\right) \qquad\qquad \text{for a circular orbit } \left(\gamma_1=0\right)
$$

$$
h_t = r_{t1}V_{t1}\cos\left(\gamma_{t1}\right)
$$

$$
\cos\left(\gamma_{t1}\right) = \frac{h_t}{r_{t1}V_{t1}} = \frac{h_t}{r_1V_{t1}}
$$

$$
\Delta\gamma = \gamma_{t1}-\textcolor{red}{\overset{0}{\cancel{\textcolor{black}{\gamma_1}}}} = \gamma_{t1}
$$

![[2026-10-28 fig5.svg]]

![[2026-10-28 fig6.svg]]

Law of cosines:

$$
\Delta V_1^2 = V_1^2+V_{1t}^2-2V_1V_{t1}\cos\left(\Delta\gamma_1\right)
$$

Do the same thing at $r_2$:

$$
\Delta V_{tot} = \left|\Delta V_1\right|-\left|\Delta V_2\right|
$$

$$
\downarrow
$$

The total $\Delta V$ is used to compute the amount of propellant.

### Hohmann transfer

In most cases, the minimum $\Delta V$ transfer between two coplanar circular orbits is found by the hohmann transfer

![[2026-10-28 fig7.svg]]

This is is a special case:

$$
r_{tp}=r_1 \qquad\qquad r_{ta}=r_2
$$

Thus, $\quad a_t = \dfrac{r_1+r_2}{2}$

$$
\varepsilon_t = -\frac{\mu}{2a_t} = -\frac{\mu}{r_1+r_2}
$$

$$
V_{t1} = \sqrt{2\left(\frac{\mu}{r_1}+\varepsilon_t\right)} \qquad\qquad V_1 = \sqrt{\frac{\mu}{r_1}}
$$

$\Delta V = V_{t1}-V_1$ since $\gamma_{t1}=0$ + $\gamma_1=0$

The transfer orbit is exactly half an orbit, so the ToF is half the full period

$$
ToF = \frac{P}{2} = \pi\sqrt{\frac{a^3}{\mu}}
$$

While the hohmann transfer is the most $\Delta V$ efficient two-impulse transfer, it is not <u>always</u> the most efficient <u>overall</u>.

### Bi-elliptic transfer

$\rightarrow$ Transfer between two circular orbits with 3 maneuvers.

![[2026-10-28 fig8.svg]]

$$
a_{t1} = \frac{r_1+r_b}{2} \qquad\qquad a_{t2} = \frac{r_2+r_b}{2}
$$

$$
\Delta V_1 = \sqrt{2\left(\frac{\mu}{r_1}+\varepsilon_{t1}\right)}-\sqrt{\frac{\mu}{r_1}}
$$

$$
\Delta V_2 = \sqrt{2\left(\frac{\mu}{r_b}+\varepsilon_{t2}\right)}-\sqrt{2\left(\frac{\mu}{r_b}-\varepsilon_{t1}\right)}
$$

$$
\Delta V_3 = \sqrt{\frac{\mu}{r_2}}-\sqrt{2\left(\frac{\mu}{r_2}+\varepsilon_{t2}\right)}
$$

$$
\Delta V_{tot} = \left|\Delta V_1\right|+\left|\Delta V_2\right|+\left|\Delta V_3\right|
$$

If we let $r_b\rightarrow\infty$, we get the bi-parabolic. Let's consider this limiting case more closely.

Define $\quad R=\dfrac{r_2}{r_1}>1$

$$
\frac{\Delta V}{V_1} = \left(\sqrt2-1\right)\left(1+\sqrt{\frac{1}{R}}\right)
$$

![[2026-10-28 fig9.svg]]

for $R<11.94$: Hohmann is always best

$R>11.94$: Bi-parabolic is always better

$R>15.88$: Any bi-elliptical is better

### Non-coplanar Maneuvers

Coplanar maneuvers change $a,e,\omega$

non-coplanar maneuvers can include all of the orbital elements.

$\rightarrow$ two elements that define the plane are $i,\ \Omega$.

There are three main categories: $i$ only, $\Omega$ only, and everything.

For an inclination-only maneuver, this means the $\Delta V$ must occur either the ascending or descending node

Since velocity doesn't change:

![[2026-10-28 fig10.svg]]

given $\Delta i\rightarrow\Delta V$?

![[2026-10-28 fig11.svg]]

$$
\Delta V = 2V_1\sin\left(\frac{\Delta i}{2}\right)
$$

### General transfers

![[2026-10-28 fig12.svg]]

$$
\Delta\bar V_1 = \bar V_{t1}-\bar V_1
$$

$$
\Delta\bar V_2 = \bar V_{t2}-\bar V_2
$$

$$
\Delta V_{tot} = \left|\Delta\bar V_1\right|+\left|\Delta\bar V_2\right|
$$

$$
\textcolor{red}{\bar V_{t1},\ \bar V_{t2}\ \text{from lambert's problem}}
$$

### Orbital perturbations

The real world is more complicated the two body problem, which assumes only acceleration caused by a single gravitating body as a point mass.

- In reality, we have many other things:
    - Central body has complex mass distribution.
    - Atmospheric drag
    - Solar radiation pressure
    - the n-body problem
    - And much more.

Let's begin by understanding how a perterbing force might change the orbital elements.

Begin by defining a local "Radial Tangential Normal (RTN)" frame for the orbiting body (or "LVLH")

![[2026-10-28 fig13.svg]]

$$
\hat e_r = \frac{\bar r}{\left\|\bar r\right\|} \qquad \hat e_n = \frac{\bar h}{\left\|\bar h\right\|} \qquad \hat e_t = \bar e_n\times\bar e_r
$$

Such that a perturbing force may be expressed as:

$$
\bar F = R\hat e_r+T\hat e_t+N\hat e_n
$$

Consider for example, semi-major axis...

$$
\varepsilon = -\frac{\mu}{2a} \ \rightarrow\ a = -\frac{\mu}{2\varepsilon} \qquad \dot a = \frac{\mu}{2\varepsilon^2}\dot\varepsilon = \frac{2a^2}{\mu}\dot\varepsilon
$$

Thus, A force that changes energy change's semi-major axis.

Derivatives of the kind we seeks are called <u>Varriational equations</u>

There are a few different forms, move notable:

"Gauss form of the variational equations"

or

"Gauss planetary Equations"

The full derivatives are in many texts

$$
\dot a = \frac{2a^2}{\sqrt{\mu p}}\left[Re\sin\left(\theta\right)+T\left(1+e\cos\theta\right)\right]
$$

$$
\dot e = \sqrt{\frac{p}{\mu}}\left[R\sin\left(\theta\right)+T\left(\cos\left(\theta\right)+\cos\left(E\right)\right)\right]
$$

$$
\dot\Omega = \sqrt{\frac{a\left(1-e^2\right)}{\mu}}\left(\frac{N\sin\left(\omega+\theta\right)}{\sin\left(i\right)\left(1+e\cos\theta\right)}\right) = \frac{rN}{\sqrt{\mu p}}\left(\frac{\sin\left(\omega+\theta\right)}{\sin\left(i\right)}\right)
$$

$$
\frac{di}{dt} = \frac{rN}{\sqrt{\mu p}}\sin\left(\omega+\theta\right)
$$

Let's study the effect of drag for a nearly circular orbit.

$$
\bar F_D = m\bar a_D = -\left(\frac{1}{2}\rho\bar V^2\right)\left(C_dA\right)\hat e_t
$$

$$
T = -\frac{\rho C_DAV^2}{2m} \qquad\qquad R,\ N,\ =0
$$

$$
\underset{\textcolor{red}{\uparrow\ \text{altitude}}}{\dot a} = \frac{2a^2}{\sqrt{\mu p}}\left(-\frac{\rho C_DAV^2}{2m}\right)\left(1-\overset{\textcolor{red}{\text{Circular}}}{\textcolor{red}{\cancel{\textcolor{black}{e}}}}\cos\theta\right) \qquad\qquad \text{For } e\approx0\ \rightarrow\ p\approx a \qquad V\approx\sqrt{\frac{\mu}{r}}\approx\sqrt{\frac{\mu}{a}}
$$

$$
\dot a = \frac{\textcolor{red}{\cancel{\textcolor{black}{2}}}a^2}{\sqrt{\mu a}}\left(-\frac{\rho C_DA\,\frac{\mu}{a}}{\textcolor{red}{\cancel{\textcolor{black}{2}}}m}\right) = -\sqrt{\mu a}\,\rho\underbrace{\frac{C_DA}{m}}
$$

$$
\frac{m}{C_DA}=\beta \quad \text{(Ballistic coefficient)}
$$

$$
\dot a = -\sqrt{\mu a}\,\frac{\rho}{\beta} \ \rightarrow\ \text{So drag reduces semi-major axis and thus energy.}
$$

From this, we can compute altitude loss over time (as a perturbation)

$$
\frac{1}{\sqrt a}\,da = -\sqrt\mu\,\frac{\rho}{\beta}\,dt
$$

$$
2\sqrt a = -\sqrt\mu\,\frac{\rho}{\beta}\,t
$$

$$
\boxed{\sqrt{a_f}-\sqrt{a_i} = -\frac{\sqrt\mu}{2}\left(\frac{\rho}{\beta}\right)\Delta t}
$$

Consider, likewise, drag and eccentricity...

$$
\dot e = \textcolor{#1a73e8}{\underbrace{\textcolor{black}{\sqrt{\frac{p}{\mu}}}}_{\text{always positive}}}\left(\textcolor{red}{\overset{R=0}{\cancel{\textcolor{black}{R}}}}\sin\theta+\textcolor{#1a73e8}{\underbrace{\textcolor{black}{\left(-\frac{1}{2}\frac{\rho V^2}{\textcolor{purple}{\beta}}\right)}}_{\text{always negative}}}\textcolor{#1a73e8}{\underbrace{\textcolor{black}{\left(\cos\theta+\frac{e+\cos\theta}{1+e\cos\theta}\right)}}_{\text{Positive on average for } 0\leq e<1}}\right)
$$

★ on average $\dot e<0$ $\rightarrow$ drag reduces eccentricity

Let us now consider gravitational perturbations from an extended bulged body

![[2026-10-28 fig14.svg]]

$$
\bar F_i = \frac{G\left(mm_i\right)}{r_i^3}\bar r_i = -\nabla\underset{\textcolor{red}{\uparrow\ \text{potential energy}}}{U_i}
$$

$$
U = -\frac{V}{m} \ \rightarrow\ \nabla\bar u=\bar a \ \rightarrow\ u_i = \frac{Gm_i}{r_i}
$$

$$
du = \frac{G\,dm}{r} \ \rightarrow\ U = \iiint_{Vol}\frac{G\rho}{r}\,dV \qquad dm = \rho\underbrace{dV}_{\text{Volume}}
$$

> [!aside]
> Jacobian ellipsoids

if the body is a sphere, we can write $dV$ in spherical coordinates.

$$
dV = r'^2\sin\phi\,d\phi\,dr'\,d\theta
$$

![[2026-10-28 fig15.svg]]

<span style="color:red">r′ is radius from center of sphere</span>

<span style="color:red">R<sub>e</sub>: Average radius</span>

$$
M = \iiint\rho\,dV = \int_{\theta=0}^{2\pi}\int_{r'=0}^{R_e}\int_{\phi=0}^{\pi}\rho r'^2\sin\phi\,d\phi\,dr'\,d\theta
$$

assume $\rho$ is a function of $r'$ only (mass like an onion)

$$
M = \underbrace{\int_0^{2\pi}d\theta}_{\textcolor{red}{2\pi}}\int_0^{R_e}\rho r'^2dr'\underbrace{\int_0^{\pi}\sin\phi\,d\phi}_{\textcolor{red}{2}} \qquad = 4\pi\int_0^{R_e}\rho r'^2dr'
$$

$$
U = G\iiint\frac{\rho}{r}\,dr'^2\sin\phi\,d\phi\,dr'\,d\theta = G\int_{\theta=0}^{2\pi}d\theta\left[\int_0^{R_e}\left(\int_0^{\pi}\frac{\sin\phi\,d\phi}{r}\right)\rho r'^2dr'\right]
$$

![[2026-10-28 fig16.svg]]

$$
r = \left(R^2+r'^2-2Rr'\cos\phi\right)^{1/2}
$$

$$
\frac{dr}{d\phi} = \frac{r'R\sin\phi}{r} \ \rightarrow\ \sin\phi\,d\phi = \frac{r}{r'R}\,dr
$$

$$
\int_0^{\pi}\frac{\sin\phi}{r}\,d\phi = \frac{1}{r'R}\int_{R_e-r'}^{R_e+r'}dr = \frac{2}{r}
$$

Then,

$$
U = G\,2\pi\left(\frac{2}{R}\right)\int_{r'=0}^{R_e}\rho r'^2dr' \qquad = \left(\frac{G}{R}\right)M
$$

Thus, $\quad U = \dfrac{GM}{R} = \dfrac{\mu}{R}$ (point mass)

Now, if $\rho$ depends on $r'$, $\theta$, and $\phi$: More complicated

we usually express the solution with spherical harmonics

$$
U = \frac{\mu}{R}-\frac{\mu}{r}\sum_{n=2}^{\infty}J_n\left(\frac{R_e}{r}\right)^nP\left(\sin\phi\right) + \frac{\mu}{r}\sum_{n=2}^{\infty}\sum_{m=0}^{n}\left(\frac{R_e}{r}\right)^nP_{n,m}\left(\sin\phi\right)\left[C_{n,m}\cos\left(m\lambda\right)+S_{n,m}\sin\left(m\lambda\right)\right]
$$

$P_n(\ )$: legendra polynomials

$J_n$: Zonal harmonics $\quad m=0,\ n\geq2$ (latitude)

$m=n\geq2$ $\rightarrow$ sectural harmonics $\quad$ (longitude)

$m\neq n$ $\rightarrow$ tesseral harmonics $\quad$ (everything is changing)

The zonal harmonics are:

$$
J_n = -\frac{1}{mR_e^n}\iiint r^nP_n\left(\sin\phi\right)dm
$$

with $J_2$ being the most dominant

Assume only $J_2$: $\qquad\qquad$ $\textcolor{red}{P_2(x)=3x^2-1}$

$$
U = \textcolor{red}{\underbrace{\textcolor{black}{\frac{\mu}{R}}}_{\text{spherical}}}-\textcolor{red}{\underbrace{\textcolor{black}{\frac{\mu}{r}J_2\left(\frac{R_e}{r}\right)^2\left(3\sin^2\left(\phi\right)-1\right)}}_{\text{perturbation}}} \qquad\qquad \sin\left(\phi\right)=\frac{z}{r}
$$

> [!aside]
> ★ sometimes see with co-latitude $\left(\theta=90-\phi\right)$

$$
\ddot r = \nabla U = -\frac{\mu}{r^3}\hat r-\frac{3}{2}J_2\left(\frac{\mu}{r^2}\right)\left(\frac{R_e}{r}\right)^2\begin{bmatrix}\left[1-5\left(\frac{z}{r}\right)^2\right]\left(\frac{x}{r}\right)\\ \left[1-5\left(\frac{z}{r}\right)^2\right]\left(\frac{y}{r}\right)\\ \left[3-5\left(\frac{z}{r}\right)^2\right]\left(\frac{z}{r}\right)\end{bmatrix}
$$

This "oblateness" effect causes a time change in the orbital elements.

$$
\dot\Omega_{J_2} = \left(\frac{-3\mu J_2R_e^2}{hp}\right)\left(\cos\left(i\right)\sin^2\left(\omega+\theta\right)\right)\left(1+e\cos\theta\right)^2
$$

and, on average,

$$
\overline{\dot\Omega} = -\frac{3}{2}nJ_2\left(\frac{R_e}{p}\right)^2\cos\left(i\right) \qquad n=\sqrt{\frac{\mu}{a^3}}\ \text{"Mean Motion"}
$$

We can choose an inclination to make $\dot\Omega$ equal to the angular rate of earth around the Sun.

$\rightarrow$ This will cause the orbit to maintain a constant geometry with respect to the sun.

"Sun-synchronous orbit"

requires $i>90°$ thus retrograde

### 3rd body effects

We can also consider gravitational perturbations from the n-body problem $\rightarrow$ sometimes called "third body effects"

This is really nothing more than the familiar n-body result, with the origin shifted to the center of the 2BP primary body

Let's recall the n-body framework...

![[2026-10-28 fig17.svg]]

$$
\bar F_i = m_i\ddot{\bar r}_i = G\sum_{\substack{j=1\\ j\neq i}}^{n}\frac{m_im_j}{r_{ij}^3}\bar r_{ij}
$$

$$
\ddot{\bar r}_1 = \frac{Gm_s}{r_{1s}^2}\bar r_{1s}+G\sum_{j=2}^{n}\frac{m_j}{r_{1j}^3}\bar r_{1j}
$$

$$
\ddot{\bar r}_s = -\frac{Gm_1}{r_{1s}^3}\bar r_{1s}+G\sum_{j=2}^{n}\frac{m_j}{r_{sj}^3}\bar r_{sj}
$$

$$
\bar r = \bar r_{1s} = \bar r_s-\bar r_1
$$

$$
\ddot{\bar r} = \ddot{\bar r}_{1s} = \ddot{\bar r}_s-\ddot{\bar r}_1 = -\textcolor{red}{\overbrace{\textcolor{black}{\frac{G\left(m_1+m_s\right)}{r_{1s}^2}}}^{\mu_1}}\bar r_{1s}+\sum\textcolor{red}{\overbrace{\textcolor{black}{Gm_j}}^{\mu_j}}\left(\frac{\bar r_{sj}}{r_{sj}^3}-\frac{\bar r_{1j}}{r_{1j}^3}\right)
$$

$$
\ddot{\bar r} = \underbrace{-\frac{\mu}{r^3}\bar r}_{\text{2BP}}+\underbrace{\sum_{j=2}^{n}\mu_j\left(\frac{\bar r_{sj}}{r_{sj}^3}-\frac{\bar r_{1j}}{r_{1j}^3}\right)}_{\text{Perturbing force}}
$$

### Interplanetary transfers and Patched conics

Consider the motivating example of a transfer from earth to mars.

![[2026-10-28 fig18.svg]]

phase 1: within Earth SOI

phase 2: Heliocentric transfer

phase 3: within mars SOI

SOI: sphere of influence

### Sphere of influence

The concept of SOI was developed by laplace and describes the approximate region where a celestial body is the primary gravitating body.

We find this by comparing the 2BP with the third body effect.

$$
r_{SOI} = R\left(\frac{m_p}{m_s}\right)^{\frac{2}{5}}
$$

![[2026-10-28 fig19.svg]]

![[2026-10-28 fig20.svg]]

$$
\bar\rho = \bar r+\bar R
$$

With planet as central body:

$$
\ddot r = -\frac{\mu_p}{r^3}\bar r+\mu_s\left(\frac{-\bar\rho}{\rho^3}+\frac{\bar R}{R^3}\right)
$$

$$
\ddot r = -\frac{\mu_p}{r^3}\bar r-\mu_s\left[\frac{\bar R+\bar r}{\left\|\bar R+\bar r\right\|^3}-\frac{\bar R}{R^3}\right] \qquad\qquad R\gg r
$$

$\uparrow$ $\bar r$ is a perturbation on $\bar R$

Suppose $f(\bar x) = \dfrac{\bar x}{\left\|\bar x\right\|^3}$ $\qquad\qquad$ $\dfrac{\partial f}{\partial\bar x} = \dfrac{1}{\left\|\bar x\right\|^3}\bar{\bar 1}-\dfrac{3}{\left\|\bar x\right\|^5}\bar x\bar x^T$

$$
\frac{\bar R+\bar r}{\left\|\bar R+\bar r\right\|^3} = f\left(\bar R+\bar r\right)\approx f\left(\bar R\right)+\left.\frac{\partial f}{\partial\bar x}\right|_{R}\bar r+\dots
$$

$$
= \frac{\bar R}{R^3}+\left(\frac{1}{R^3}\bar{\bar 1}-\frac{3}{R^5}\bar R\bar R^T\right)\bar r+\dots
$$

$$
\ddot r = -\frac{\mu_p}{r^3}\bar r-\mu_s\left[\textcolor{red}{\cancel{\textcolor{black}{\frac{\bar R}{R^3}}}}+\left(\bar{\bar 1}-\frac{3}{R^2}\bar R\bar R^T\right)\frac{\bar r}{R^3}-\textcolor{red}{\cancel{\textcolor{black}{\frac{\bar R}{R^3}}}}\right]
$$

$$
a_{2B,p}\sim\frac{\mu_p}{r^2} \qquad\qquad a_{3B,p}\sim\frac{\mu_sr}{R^3}
$$

Ratio $\quad \varepsilon_p = \dfrac{a_{3B,p}}{a_{2B,p}} = \dfrac{\mu_sr^3}{\mu_pR^3}$

Now with the sun as central body...

$$
\ddot\rho = -\frac{\mu_s}{\rho^2}\bar\rho+\mu_p\left[-\frac{\bar r}{r^3}-\frac{\bar R}{R^3}\right] \qquad\qquad R\gg r \qquad \bar\rho=\bar R+\bar r
$$

$$
a_{2B,s}\sim\frac{\mu_s}{R^2} \qquad\qquad a_{3B,s}\sim\frac{\mu_p}{r^2}
$$

$$
\varepsilon_s = \frac{a_{3B,s}}{a_{2B,s}} = \frac{\mu_pR^2}{\mu_sr^2}
$$

When $\varepsilon_s=\varepsilon_p$ $\ \rightarrow\ $ $\dfrac{\mu_pR^2}{\mu_sr^2} = \dfrac{\mu_sr^3}{\mu_pR^3}$

$$
\left(\frac{r}{R}\right)^5 = \left(\frac{\mu_p}{\mu_s}\right)^2 = \left(\frac{m_p}{m_s}\right)^2
$$

Thus, $\quad r_{SOI} = R\left(\dfrac{m_p}{m_s}\right)^{\frac{2}{5}}$

Return to patched conic discussion...

We typically solve for phase 2 first since this produces the boundary conditions for phase 1 and phase 3.

$\rightarrow$ given launch and arrival date

$\rightarrow$ $\bar r_1$ and $\bar r_2$ is known from spice

$\rightarrow$ solve lamberts problem $\rightarrow$ $\bar v_1$ and $\bar v_2$ (heliocentric)

$\rightarrow$ Convert at endpoints to a planet centered frame to get $V_{\infty1}$ and $V_{\infty2}$

![[2026-10-28 fig21.svg]]

### Phase 1

Since $V_{\infty1}>0$ to escape, we are on a hyperbolic orbit relative to Earth in phase 1

$\rightarrow$ All that really matters is to get to the correct heliocentric trajectory

To do this, we need the departure asymptotic direction and the magnitude of $V_\infty$.

The miss distance $\Delta$ and $V_\infty$ determine the periopsis altitude

![[2026-10-28 fig22.svg]]

$$
\bar h = \bar r\times\bar v = rv\cos\left(\gamma\right)
$$

$$
\text{@ SOI}\ \rightarrow\ h = V_\infty\Delta
$$

Therefore, suppose we start in a parking orbit around earth.

- Assume that $\Delta V$ is applied at periopsis of the hyperbolic escape trajectory
- Assume no plane change
- Assume $r_{SOI}\approx\infty\ \rightarrow\ \varepsilon=\dfrac{V_\infty^2}{2}$

$$
\varepsilon = \frac{V_{\infty1}^2}{2} = \frac{V_p^2}{2}-\frac{\mu}{r_p} \qquad\qquad V_{\infty1}^2 = V_p^2-\frac{2\mu}{r_p}
$$

$$
\downarrow
$$

$$
V_p = \sqrt{V_{\infty1}^2+\frac{2\mu}{r_p}}
$$

$$
V_{parking} = \sqrt{\frac{\mu}{r_p}}\ \text{(circular)}
$$

We can now compute $\Delta V$ as...

$$
\Delta V = V_p-V_{parking} = \sqrt{V_{\infty1}^2+\frac{2\mu}{r_p}}-\sqrt{\frac{\mu}{r_p}}
$$

Note: how to get $V_{\infty1}$...

![[2026-10-28 fig23.svg]]

$$
\bar V_1 = \bar V_E+\bar V_{\infty1}
$$

$$
\downarrow
$$

$$
\bar V_{\infty1} = \bar V_1-\bar V_E
$$

### Phase 3 (Planetary arrival)

In our Mars transfer example

![[2026-10-28 fig24.svg]]

$$
\bar V_{\infty2} = \bar V_2-\bar V_m
$$

We generally select $\Delta$ to get us a descent periopsis altitude for either:

1. A propulsive (mars) orbit insertion maneuver
2. planetary entry (or impact), where we want a specific FPA at atmospheric interface

#1. To get the required $\Delta$ for a specified $r_p$

$$
\varepsilon = \frac{V_{\infty}^2}{2} = \frac{V_p}{2}-\frac{\mu}{r_p} \ \rightarrow\ V_p = \sqrt{V_{\infty2}^2+\frac{2\mu}{r_p}}
$$

$$
h = V_{\infty2}\Delta = r_pV_p \ \rightarrow\ \Delta = \frac{r_pV_p}{V_{\infty2}}
$$

#2 to get $\Delta$ for a specified flight angle at $r_{atm}$

$$
V_{atm} = \sqrt{V_{\infty2}^2+\frac{2\mu}{r_{atm}}}
$$

$$
h_{atm} = r_{atm}V_{atm}\cos\left(\gamma_{atm}\right) = V_{\infty2}\Delta \ \rightarrow\ \Delta = \frac{r_{atm}V_{atm}\cos\left(\gamma_{atm}\right)}{V_{\infty2}}
$$

### Gravity assisted trajectories

A trajectory that uses a planets velocity and SOI to increase or decrease velocity.

- trailing/Backside flyby

![[2026-10-28 fig25.svg]]

$$
\left\|\bar V_\infty^-\right\| = \left\|\bar V_\infty^+\right\|
$$

$$
\bar V_1 = \bar V_p+\bar V_\infty^-
$$

$$
\bar V_1 = \bar V_p+V_\infty^+
$$

at SOI intrance $\qquad\qquad\qquad\qquad$ at SOI exit

![[2026-10-28 fig26.svg]]

![[2026-10-28 fig27.svg]]