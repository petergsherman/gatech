---
note_type: refined-lecture
course: AE6353
lecture_date: 2026-11-30
source_pdf: '[[11-30-2026-om rough notes.pdf]]'
tags:
- gt
- notes/refined
permalink: brain/ae6353-orbital-mechanics/refined-notes/2026-11-30-refined-notes
---

# AE6353 — Lecture 2026-11-30

Recall for hyperbolic orbits

$$
\sin\left(\frac{\delta}{2}\right) = \frac{1}{e} \ \rightarrow\ \delta = 2\sin^{-1}\left(\frac{1}{e}\right)
$$

$$
r_p = a\left(1-e\right)
$$

$$
\varepsilon = \frac{V_\infty^2}{2} = \frac{-\mu}{2a}
$$

For a given $V_\infty$, we have a given semi-major axis

as $r_p\downarrow$ we get that $e\rightarrow1$, $\delta\rightarrow\delta_{max}$

a large turn angle enables a larger change in heliocentric velocity (lower altitude)

### Example

An interstellar probe mission is designed to fly by Saturn on a transfer orbit that arrives at Saturn with a heliocentric velocity at 7 km/s and a heliocentric FPA of 40 deg. Design a flyby to escape the solar system

$$
V_{esc} = \sqrt{\frac{2\mu}{r_{sat}}} \qquad\qquad \begin{aligned} r_{sat} &= 1426\times10^6\ \text{km}\\ \mu_{sat} &= 3.795\times10^7\\ \mu_{sun} &= 1.327\times10^{11}\end{aligned}
$$

$$
V_{sat} = \sqrt{\frac{\mu_{sun}}{r_{sat}}} = \sqrt{\frac{1.327\times10^{11}}{1426\times10^6\ \text{km}}} = 9.65\ \text{km/s}
$$

$$
V_{esc} = \sqrt2\,V_{sat} = 13.64\ \text{km/s}
$$

We need to increase velocity → backside flyby

![[2026-11-30 fig1.svg]]

$$
\delta = \alpha^- - \alpha^+
$$

at SOI entrance

![[2026-11-30 fig2.svg]]

$$
\left\|\bar V_\infty^-\right\|^2 = \left(V^-\right)^2+\left(V_{sat}\right)^2-2V^-V_{sat}\cos\left(\gamma^-\right)
$$

$$
V_\infty^- = 6.213\ \text{km/s}
$$

$$
\frac{V_\infty^-}{\sin\left(\gamma^-\right)} = \frac{V_{sat}}{\sin\left(\alpha^--\gamma^-\right)} \qquad\qquad \alpha^--\gamma^- = 93.6\ \text{deg} \ \rightarrow\ \alpha^- = 93.6+40 = 133.6\ \text{deg}
$$

Now, determine the exit condition to escape $\left(V_1^+ = 13.64\ \text{km/s}\right)$

at SOI exit

![[2026-11-30 fig3.svg]]

$$
V_\infty^+ = V_\infty^- = 6.213\ \text{km/s} \qquad\qquad \text{find gamma}
$$

$$
\left(V_\infty^+\right)^2 = \left(V_1^+\right)^2+\left(V_{sat}\right)^2-2\left(V_1^+\right)\left(V_{sat}\right)\cos\left(\gamma^+\right)
$$

Solve $\rightarrow \gamma^+ = 23.94$ degrees

$$
\frac{V_\infty^+}{\sin\left(\gamma^+\right)} = \frac{V_{sat}}{\sin\left(\alpha^+-\gamma^+\right)} \ \rightarrow\ \alpha^+ = 62.98\ \text{deg}
$$

$$
\delta = \alpha^--\alpha^+ = 133.6-62.98 = 70.62\ \text{deg}
$$

Consider the trajectory inside the SOI

$$
\varepsilon = \frac{V_\infty^2}{2} = 19.3\ \frac{\text{km}^2}{\text{s}^2} > 0
$$

$$
\varepsilon = \frac{-\mu}{2a} \ \rightarrow\ a = \frac{-\mu_{sat}}{2\varepsilon} = -9.83\times10^3\ \text{km}
$$

$$
e = \frac{1}{\sin\left(\frac{\delta}{2}\right)} = 1.73
$$

$$
r_p = a\left(1-e\right) = 7.18\times10^5\ \text{km} \qquad\qquad \begin{aligned} r_{sat} &= 6.04\times10^4\ \text{km}\\ r_{titan} &= 1.2\times10^6\ \text{km}\end{aligned}
$$

to achieve this, we need $\Delta$?

$$
h = r_pv_p = v_\infty\Delta \ \rightarrow\ \Delta = \frac{r_pv_p}{V_\infty}
$$

$\varepsilon = \dfrac{v_p^2}{2}-\dfrac{\mu}{r_p}\ \rightarrow$ <mark style="background:#ffec99">Δ = 1.39×10⁶ km</mark>

### Oberth maneuver

An Oberth maneuver is one performed at high speeds, usually near periapsis to maximize the change in energy from $\Delta v$.

Recall,

$$
\varepsilon_1 = \frac{v^2}{2}-\frac{\mu}{r}
$$

$$
\varepsilon_1 = \frac{\left(v+\Delta v\right)^2}{2}-\frac{\mu}{r} = \frac{v^2+2v\Delta v+\Delta v^2}{2}-\frac{\mu}{r}
$$

$$
\Delta\varepsilon = \varepsilon_2-\varepsilon_1 = \textcolor{red}{\cancel{\textcolor{black}{\frac{v^2}{2}}}}+\frac{2v\Delta v+\Delta v^2}{2}-\textcolor{red}{\cancel{\textcolor{black}{\frac{\mu}{r}}}}-\textcolor{red}{\cancel{\textcolor{black}{\frac{v^2}{2}}}}+\textcolor{red}{\cancel{\textcolor{black}{\frac{\mu}{r}}}}
$$

This can also be helpful for departure or arrival

![[2026-11-30 fig4.svg]]

### Rocket vehicle dynamics

We have seen how maneuvers may impact $\Delta v$ to change the trajectory of a spacecraft.

These $\Delta v$s are usually achieved with a rocket

### Thrust equation

Consider a 1D static rocket

![[2026-11-30 fig5.svg]]

$$
0 = -T+\left(P_e-P_a\right)A_e+\dot mv_e
$$

$$
\rightarrow\ T = \dot mv_e+\left(P_e-P_a\right)A_e \qquad\qquad V_{eq} = V_e+\frac{\left(P_e-P_a\right)A_e}{\dot m}
$$

$$
T = \dot mV_{eq}
$$

or in vacuum

$$
\boxed{T = \dot mV_e}
$$

### Specific impulse, $I_{sp}$

Define the specific impulse to be the impulse achieved by a unit weight of propellant on earth at sea level.

$$
I_{sp} = \frac{I}{m_pg_0} \qquad\qquad g = 9.81\ \text{m/s}^2
$$

What is impulse?

$$
\rightarrow\ I = \int T\,dt = \int\dot mv_e\,dt = V_e\int\frac{dm}{\textcolor{red}{\cancel{\textcolor{black}{dt}}}}\,\textcolor{red}{\cancel{\textcolor{black}{dt}}} = v_e\int dm
$$

$$
I = V_em_p
$$

Then,

$$
I_{sp} = \frac{I}{m_pg_0} = \frac{V_e}{g_0} \ \rightarrow\ \boxed{V_e = I_{sp}g_0}
$$

be careful with signs

$$
I_{sp} = \frac{V_e}{g_0} = \frac{T}{\dot mg_0} \ \rightarrow\ \boxed{I_{sp} = \frac{T}{\dot mg_0} \ \rightarrow\ \dot m = \frac{T}{I_{sp}g_0}}
$$

### Rocket equation

Consider a 1D rocket

![[2026-11-30 fig6.svg]]

linear momentum (conserved)

$$
mv = \left(m+dm\right)\left(v+dv\right)+\left(-dm\right)\left(v-V_e\right)
$$

$$
\textcolor{red}{\cancel{\textcolor{black}{mv}}} = \textcolor{red}{\cancel{\textcolor{black}{mv}}}+\textcolor{red}{\cancel{\textcolor{black}{v\,dm}}}+m\,dv+\underset{\textcolor{red}{0\ \text{higher order}}}{\textcolor{red}{\cancel{\textcolor{black}{dm\,dv}}}}-\textcolor{red}{\cancel{\textcolor{black}{v\,dm}}}+V_e\,dm
$$

Thus,

$$
0 = m\,dv-V_e\,dm \ \rightarrow\ dv = \frac{-V_e}{m}\,dm
$$

$$
\int_{v_0}^{v_f}dv = \int_{m_0}^{m_f}\frac{-V_e}{m}\,dm
$$

$$
V_f-V_0 = -V_e\ln\left(\frac{m_f}{m_0}\right)
$$

Thus,

$$
\Delta v = V_e\ln\left(\frac{m_0}{m_f}\right)
$$

$$
\boxed{\Delta v = g_0I_{sp}\ln\left(\frac{m_0}{m_f}\right) \ \rightarrow\ \frac{m_0}{m_f} = \exp\left(\frac{\Delta v}{g_0I_{sp}}\right)}
$$

let's now define $\eta = \dfrac{m_0}{m_f}$ to be the mass ratio

Now, real rockets consist of propellant (that we expel), structure of rocket, and the payload

$$
m_0 = m_p+m_s+m_L
$$

Therefore

$$
\eta = \frac{m_0}{m_f} = \frac{m_p+m_s+m_L}{m_s+m_L} > 1
$$

We see that

$$
\frac{1}{\eta} = \frac{m_f}{m_0} = \frac{m_0-m_p}{m_0} = 1-\frac{m_p}{m_0}
$$

$$
= 1-\underbrace{\left(\frac{m_s+m_p}{m_0}\right)}_{1-\pi}\underbrace{\left(\frac{m_p}{m_s+m_p}\right)}_{1-\epsilon}
$$

payload ratio:

$$
\pi = \frac{m_L}{m_0}
$$

Structural ratio:

$$
\epsilon = \frac{m_s}{m_s+m_p}
$$

$$
\frac{1}{\eta} = 1-\left(1-\pi\right)\left(1-\epsilon\right) = -\pi\epsilon+\pi+\epsilon = \epsilon+\left(1-\epsilon\right)\pi
$$

such that

$$
\Delta v = I_{sp}g_0\ln\left(\eta\right)
$$

$$
\Delta v = -I_{sp}g_0\ln\left(\frac{1}{\eta}\right)
$$

$$
= -I_{sp}g_0\ln\left(\epsilon+\left(1-\epsilon\right)\pi\right)
$$

If we have no payload, $\pi=0 \rightarrow \Delta v = -I_{sp}g_0\ln\left(\epsilon\right)$

So, to get $\Delta v\rightarrow\infty$, we need $\epsilon\rightarrow0$

![[2026-11-30 fig7.svg]]

The key idea behind staging is that the upper stages are the payload of the lower stages.

Consider, for example, a simple two stage rocket.

![[2026-11-30 fig8.svg]]

$$
m_0 = m_{0_1} = m_{p1}+m_{s1}+m_{L1}
$$

$$
= m_{p1}+m_{s1}+\underbrace{m_{p2}+m_{ms2}+m_L}
$$

$$
\underbrace{m_{02} = m_{p2}+m_{s2}+m_L}_{\textcolor{purple}{\nearrow\ \text{into the brace above}}}
$$

To solve a rocket staging problem, we apply the rocket equation for each stage going backwards

The total $\Delta v$ of multiple stages is the sum of the $\Delta v$s

$$
\Delta v_\star = \sum_{i=1}^{N}\Delta v_i = \sum_{i=1}^{N}g_0I_{sp}\ln\left(MR_i\right) = -\sum_{i=1}^{N}g_0I_{sp}\ln\left(\epsilon+\left(1-\epsilon\right)\pi\right)
$$

The total payload ratio of $n$ stages is multiplicative

$$
\pi_i = \frac{m_{L_i}}{m_{0_i}} \qquad\qquad \text{remember,}\quad m_{L_{i-1}} = m_{0_i}
$$

$$
\pi_\star = \frac{m_L}{m_0} = \underbrace{\frac{m_L}{m_{0n}}}_{\pi_n}\cdot\frac{\overbrace{m_{0n}}^{m_{Ln-1}}}{m_{0n-1}}\cdot\frac{m_{0n-1}}{m_{0n-2}}\cdot\ldots\cdot\frac{m_{02}}{m_0}
$$

$$
\pi_\star = \prod_{k=1}^{n}\pi_k
$$

> [!aside]
> No staging on the test!!!

### Circular restricted 3-body problem (CR3BP)

Consider two large bodies with mutual gravitational attraction.

Suppose that $m_1>m_2$, but not $m_1 >> m_2$

We investigate the special case which the two bodies orbit each other in a circle (earth-moon) with radius $r_{12}$

Define a rotating coordinate system with the origin at the center of mass, the x-axis along the line connecting the two bodies (+ towards small body), z-axis $= \hat h \perp$ orbital plane, y-axis completes the RHS

![[2026-11-30 fig9.svg]]

Now, introduce a spacecraft $m << m_2 < m_1$

Begin by considering the rotating frame, which has $\bar\omega = \omega\hat k$

$$
\omega = \frac{2\pi}{P} = \sqrt{\frac{\mu}{r_{12}^{\,3}}} = n \ \leftarrow\ \text{mean motion}
$$

where $\mu = G\left(m_1+m_2\right)$

We also know that the CM lies along the x-axis

by definition:

$$
CM_{\textcolor{purple}{x}} = \frac{m_1x_1+m_2x_2}{m_1+m_2} = 0 \ \rightarrow\ m_1x_1+m_2x_2 = 0
$$

![[2026-11-30 fig10.svg]]

Thus, $x_2 = x_1+r_{12}$

$$
m_1x_1+m_2\left(x_1+r_{12}\right) = 0 \ \rightarrow\ \left(m_1+m_2\right)x_1+m_2r_{12} = 0
$$

$$
x_1 = -\underbrace{\frac{m_2}{m_1+m_2}}_{\alpha_2}r_{12} = -\alpha_2r_{12} \qquad \text{also} \qquad x_2 = \underbrace{\frac{m_1}{m_1+m_2}}_{\alpha_1}r_{12} = \alpha_1r_{12}
$$

Let the spacecraft locate at:

$$
\bar r = \begin{Bmatrix}x\\y\\z\end{Bmatrix} = x\hat\imath+y\hat\jmath+z\hat k
$$

Such that

$$
\bar r_1 = \begin{Bmatrix}x\\y\\z\end{Bmatrix}-\begin{Bmatrix}x_1\\0\\0\end{Bmatrix} = \left(x-x_1\right)\hat\imath+y\hat\jmath+z\hat k
$$

$$
= \left(x+\alpha_2r_{12}\right)\hat\imath+y\hat\jmath+z\hat k
$$

$$
\bar r_2 = \begin{Bmatrix}x\\y\\z\end{Bmatrix}-\begin{Bmatrix}x_2\\0\\0\end{Bmatrix} = \left(x-x_2\right)\hat\imath+y\hat\jmath+z\hat k
$$

$$
= \left(x-\alpha_1r_{12}\right)\hat\imath+y\hat\jmath+z\hat k
$$

Now, take the time derivative of $\bar r$ twice

$$
{}^{I}\dot{\bar r} = {}^{C}\dot{\bar r}+\bar\omega\times\bar r
$$

$$
{}^{I}\ddot{\bar r} = \frac{{}^{C}d}{dt}\left({}^{I}\dot{\bar r}\right)+\bar\omega\times\left({}^{I}\dot{\bar r}\right)
$$

$$
{}^{I}\ddot{\bar r} = {}^{C}\ddot{\bar r}+\underset{\textcolor{red}{\dot\omega=0}}{\textcolor{red}{\cancel{\textcolor{black}{\dot{\bar\omega}\times\bar r}}}}+\bar\omega\times{}^{C}\dot{\bar r}+\bar\omega\times{}^{C}\dot{\bar r}+\bar\omega\times\left(\bar\omega\times\bar r\right)
$$

$$
{}^{I}\ddot{\bar r} = {}^{C}\ddot{\bar r}+2\bar\omega\times{}^{C}\ddot{\bar r}+\bar\omega+\left(\bar\omega\times\bar r\right)
$$

$$
\bar r = \begin{Bmatrix}x\\y\\z\end{Bmatrix} \ \rightarrow\ {}^{C}\dot{\bar r} = \begin{Bmatrix}\dot x\\\dot y\\\dot z\end{Bmatrix} \ \rightarrow\ {}^{C}\ddot{\bar r} = \begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix}
$$

$$
\bar\omega\times{}^{C}\dot{\bar r} = \begin{Bmatrix}0\\0\\\omega\end{Bmatrix}\times\begin{Bmatrix}\dot x\\\dot y\\\dot z\end{Bmatrix} = \begin{Bmatrix}-\omega\dot y\\\omega\dot x\\0\end{Bmatrix}
$$

$$
\bar\omega\times\left(\bar\omega\times\bar r\right) = \begin{Bmatrix}0\\0\\\omega\end{Bmatrix}\times\left(\begin{Bmatrix}0\\0\\\omega\end{Bmatrix}\times\begin{Bmatrix}x\\y\\z\end{Bmatrix}\right) = \begin{Bmatrix}0\\0\\\omega\end{Bmatrix}\times\begin{Bmatrix}-\omega y\\\omega x\\0\end{Bmatrix} = \begin{Bmatrix}-\omega^2x\\-\omega^2y\\0\end{Bmatrix}
$$

$$
{}^{I}\ddot{\bar r} = \begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix}+2\begin{Bmatrix}-\omega\dot y\\\omega\dot x\\0\end{Bmatrix}+\begin{Bmatrix}-\omega^2x\\-\omega^2y\\0\end{Bmatrix}
$$

From the n-body problem

$$
\bar F_g = -Gm\sum_{i=1}^{2}\frac{m_i}{r_i^{\,3}}\,\bar r_i = -\frac{\mu_1m}{r_1^{\,3}}\,\bar r_1-\frac{\mu_2m}{r_2^{\,3}}\,\bar r_2
$$

$$
m\,{}^{I}\ddot{\bar r} = \bar F_g
$$

$$
{}^{I}\ddot{\bar r} = -\frac{\mu_1}{r_1^{\,3}}\,\bar r_1-\frac{\mu_2}{r_2^{\,3}}\,\bar r_2
$$

$$
\begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix}+2\begin{Bmatrix}-\omega y\\\omega x\\0\end{Bmatrix}+\begin{Bmatrix}-\omega^2x\\-\omega^2y\\0\end{Bmatrix} = -\frac{\mu_1}{r_1^{\,3}}\begin{Bmatrix}x+\alpha_2r_{12}\\y\\z\end{Bmatrix}-\frac{\mu_2}{r_2^{\,3}}\begin{Bmatrix}x-\alpha_1r_{12}\\y\\z\end{Bmatrix}
$$

$$
\ddot x-2\omega\dot y-\omega^2x = -\frac{\mu_1}{r_1^{\,3}}\left(x-\alpha_2r_{12}\right)-\frac{\mu_2}{r_2^{\,3}}\left(x-\alpha_1r_{12}\right)
$$

$$
\ddot y+2\omega\dot x-\omega^2y = -\frac{\mu}{r_1^{\,3}}\,y-\frac{\mu_2}{r_2^{\,3}}\,y
$$

$$
\ddot z = -\frac{\mu}{r_1^{\,3}}\,z-\frac{\mu_2}{r_2^{\,3}}\,z
$$

### Lagrange points (equilibrium points)

To find the equilibrium points, consider the condition

$$
\dot x=\dot y=\dot z=0 \quad \text{and} \quad \ddot x=\ddot y=\ddot z=0
$$

$$
-\omega^2x = -\frac{\mu_1}{r_1^{\,3}}\left(x+\alpha_2r_{12}\right)-\frac{\mu_2}{r_2^{\,3}}\left(x+\alpha_1r_{12}\right)
$$

$$
-\omega^2y = -\frac{\mu_1}{r_1^{\,3}}\,y-\frac{\mu_2}{r_2^{\,3}}\,y
$$

$$
0 = -\frac{\mu_1}{r_1^{\,3}}\,z-\frac{\mu_2}{r_2^{\,3}}\,z = -\overset{\textcolor{red}{0}}{\textcolor{red}{\cancel{\textcolor{black}{z}}}}\left(\frac{\mu_1}{r_1^{\,3}}+\frac{\mu_2}{r_2^{\,3}}\right)
$$

Now, let's find equilibrium points where $x\neq0$ and $y\neq0$

Recall

$$
\alpha_1 = \frac{m_1}{m_1+m_2},\quad \alpha_2 = \frac{m_2}{m_1+m_2} \qquad \text{So,}\quad \alpha_1+\alpha_2 = 1
$$

$$
\mu_1 = Gm_1,\quad \mu_2 = Gm_2,\quad \mu = G\left(m_1+m_2\right)
$$

So,

$$
\alpha_1 = \frac{\mu_1}{\mu} \ \rightarrow\ \mu_1 = \alpha_1\mu,\quad \mu_2 = \alpha_2\mu \qquad\qquad \omega^2 = \frac{\mu}{r_{12}^{\,3}}
$$

for $x$:

$$
-\frac{\mu}{r_{12}^{\,3}}\,x = -\frac{\mu_1}{r_1^{\,3}}\left(x+\alpha_2r_{12}\right)-\frac{\mu_2}{r_{12}}\left(x-\alpha_1r_{12}\right) \qquad \text{divide by } -\mu
$$

$$
\frac{x}{r_{12}^{\,3}} = \frac{1-\alpha_2}{r_{12}^{\,3}}\left(x+\alpha_2r_{12}\right)+\frac{\alpha_2}{r_2^{\,3}}\left(x-r_{12}+\alpha_2r_{12}\right)
$$

for $y$: Since $y\neq0$

$$
-\frac{\mu}{r_{12}^{\,3}} = -\frac{\mu_1}{r_1^{\,3}}-\frac{\mu_2}{r_2^{\,3}} \quad = \quad \frac{\mu}{r_{12}^{\,3}} = \frac{\mu_1}{r_1^{\,3}}+\frac{\mu_2}{r_2^{\,3}}
$$

$$
\frac{1}{r_{12}^{\,3}} = \frac{1-\alpha_2}{r_1^{\,3}}+\frac{\alpha_2}{r_2^{\,3}}
$$

mult by $x$:

$$
\frac{x}{r_{12}^{\,3}} = \frac{\left(1-\alpha_2\right)}{r_1^{\,3}}\,x+\frac{\alpha_2}{r_2^{\,3}}\,x
$$

$$
\textcolor{red}{\cancel{\textcolor{black}{\frac{\left(1-\alpha_2\right)}{r_1^{\,3}}\,x}}}+\textcolor{red}{\cancel{\textcolor{black}{\frac{\alpha_2}{r_2^{\,3}}\,x}}} = \textcolor{red}{\cancel{\textcolor{black}{\frac{1-\alpha_2}{r_1^{\,3}}\,(x}}}+\alpha_2r_{12})+\textcolor{red}{\cancel{\textcolor{black}{\frac{\alpha_2}{r_2^{\,3}}\,(x}}}-r_{12}+\alpha_2r_{12})
$$

$$
0 = \frac{1-\alpha_2}{r_1^{\,3}}\,\alpha_2r_{12}+\frac{\alpha_2}{r_2^{\,3}}\left(-r_{12}+\alpha_2r_{12}\right)
$$

$$
0 = \left(\frac{\left(1-\alpha_2\right)}{r_1^{\,3}}+\frac{\alpha_2}{r_2^{\,3}}\right)\alpha_2r_{12}-\frac{\alpha_2}{r_2^{\,3}}\,r_{12}
$$

$$
\frac{\textcolor{red}{\cancel{\textcolor{black}{\alpha_2r_{12}}}}}{r_{12}^{\,3}} = \frac{\textcolor{red}{\cancel{\textcolor{black}{\alpha_2r_{12}}}}}{r_2^{\,3}} \ \rightarrow\ r_2^{\,3} = r_{12}^{\,3} \ \rightarrow\ r_2 = r_{12}
$$

From the y-equation:

$$
\frac{1}{r_{12}^{\,3}} = \frac{1-\alpha_2}{r_1^{\,3}}+\frac{\alpha_2}{r_2^{\,3}} \ \rightarrow\ \frac{1}{r_{12}^{\,3}} = \frac{1-\alpha_2}{r_1^{\,3}}\textcolor{purple}{+}\frac{\alpha_2}{r_{12}^{\,3}}
$$

$$
r_1^{\,3} = r_{12}^{\,3} \ \rightarrow\ r_1 = r_{12} = r_{12}
$$

Since $r_1=r_2=r_{12}$, we know there are a pair of Lagrange points at the vertex of an equilateral triangle.

![[2026-11-30 fig11.svg]]

Finding the x-y coordinates...

$$
y = r_1\sin\left(60\right) = \pm\frac{\sqrt3}{2}\,r_{12}
$$

$$
x = \frac{r_{12}}{2}-\alpha_2r_{12}
$$

Thus, the two equilateral points are Lagrange points $L_4,\ L_5$

$$
L_4, L_5:\ x = \frac{r_{12}}{2}-\alpha_2r_{12},\quad y = \pm\frac{\sqrt3}{2}\,r_{12},\quad z = 0
$$

---

The other Lagrange points occur when $y=0$

In this case, the spacecraft position with respect to $m_1$ and $m_2$ is

$$
\bar r_1 = \left(x+\alpha_2r_{12}\right)\hat\imath
$$

$$
\bar r_2 = \left(x-\alpha_1r_{12}\right)\hat\imath = \left(x-r_{12}+\alpha_2r_{12}\right)\hat\imath
$$

with magnitudes

$$
r_1 = \left|x+\alpha_2r_{12}\right| \qquad r_2 = \left|x-r_{12}+\alpha_2r_{12}\right|
$$

Recall after setting $\dot x=\dot y=\dot z=0$ and $\ddot x=\ddot y=\ddot z=0$

$$
-\omega^2x = -\frac{\mu_1}{r_1^{\,3}}\left(x+\alpha_2r_{12}\right)-\frac{\mu_2}{r_2^{\,3}}\left(x-\alpha_1r_{12}\right)
$$

which becomes

$$
\frac{x}{r_{12}^{\,3}} = \frac{1-\alpha_2}{r_1^{\,3}}\left(x+\alpha_2r_{12}\right)+\frac{\alpha_2}{r_2^{\,3}}\left(x-r_{12}+\alpha_2r_{12}\right)
$$

let $\xi = \dfrac{x}{r_{12}}$ to get:

$$
\xi = \left(1-\alpha_2\right)\frac{\xi+\alpha_2}{\left|\xi+\alpha_2\right|^3}+\alpha_2\left(\frac{\xi+\alpha_2-1}{\left|\xi+\alpha_2-1\right|^3}\right)
$$

or

$$
f\left(\alpha_2,\xi\right) = \left(1-\alpha_2\right)\left(\frac{\xi+\alpha_2}{\left|\xi+\alpha_2\right|^3}\right)+\alpha_2\left(\frac{\xi+\alpha_2-1}{\left|\xi+\alpha_2-1\right|^3}\right)-\xi = 0
$$

we find this to have 3 roots, corresponding to $L_1, L_2, L_3$

![[2026-11-30 fig12.svg]]

for earth-moon:

$$
\begin{aligned} L_1 &: x = 0.8369\,r_{12}\\ L_2 &: x = 1.156\,r_{12}\\ L_3 &: x = -1.005\,r_{12}\end{aligned}
$$

All five

![[2026-11-30 fig13.svg]]

### The Jacobi constant

it's the only known integral of motion for the CR3BP

To derive: multiply the equations of motion by $\dot x$, $\dot y$, and $\dot z$

$$
\ddot x\dot x-\textcolor{red}{\cancel{\textcolor{black}{2\omega^2\dot y\dot x}}}-\omega^2x\dot x = -\frac{\mu_1}{r_1^{\,3}}\left(x\dot x+\alpha_2r_{12}\dot x\right)-\frac{\mu_2}{r_2^{\,3}}\left(x\dot x-\alpha_1r_{12}\dot x\right)
$$

$$
\ddot y\dot y+\textcolor{red}{\cancel{\textcolor{black}{2\omega\dot x\dot y}}}-\omega^2y\dot y = -\frac{\mu_1}{r_1^{\,3}}\,y\dot y-\frac{\mu_2}{r_2^{\,3}}\,y\dot y
$$

$$
\ddot z\dot z = -\frac{\mu_1}{r_1^{\,3}}\,z\dot z-\frac{\mu_2}{r_2^{\,3}}\,z\dot z
$$

$$
\ddot x\dot x+\ddot y\dot y+\ddot z\dot z-\omega^2\left(x\dot x+y\dot y\right) = -\frac{\mu_1}{r_1^{\,3}}\left(x\dot x+y\dot y+z\dot z+\alpha_2r_{12}\dot x\right) \qquad \text{Ⓐ}
$$

$$
-\frac{\mu_2}{r_2^{\,3}}\left(x\dot x+y\dot y+z\dot z-\alpha_1r_{12}\dot x\right)
$$

$$
\ddot x\dot x+\ddot y\dot y+\ddot z\dot z = \frac12\frac{d}{dt}\left(\dot x^2+\dot y^2+\dot z^2\right) = \frac12\frac{d}{dt}\left(v^2\right)
$$

and, likewise,

$$
x\dot x+y\dot y = \frac12\frac{d}{dt}\left(x^2+y^2\right)
$$

now, let's think about the derivatives of $r_1$ and $r_2$

$$
r_1^2 = \left(x+\alpha_2r_{12}\right)^2+y^2+z^2
$$

$$
\frac{d}{dt}\,r_1^2 = 2r_1\dot r_1 = 2\left(x+\alpha_2r_{12}\right)\dot x+2y\dot y+2z\dot z
$$

$$
\hookrightarrow\ \dot r_1 = \frac{1}{r_1}\left(x\dot x+y\dot y+z\dot z+\alpha_2r_{12}\dot x\right)
$$

What is

$$
\frac{d}{dt}\frac{1}{r_1} = \frac{d}{dt}\,r^{-1} = -\frac{1}{r_1^2}\,\dot r_1 = -\frac{1}{r_1^3}\left(x\dot x+y\dot y+z\dot z+\alpha_2r_{12}\dot x\right)
$$

Substitute back into Ⓐ

$$
\frac12\frac{d}{dt}\left(v^2\right)-\omega^2\frac12\frac{d}{dt}\left(x^2+y^2\right) = \mu_1\frac{d}{dt}\left(\frac{1}{r_1}\right)+\mu_2\frac{d}{dt}\left(\frac{1}{r_2}\right)
$$

$$
\frac{d}{dt}\left[\frac12v^2-\frac12\omega^2\left(x^2+y^2\right)-\frac{\mu_1}{r_1}-\frac{\mu_2}{r_2}\right] = 0
$$

integrate

$$
\frac12v^2-\frac12\omega^2\left(x^2+y^2\right)-\frac{\mu_1}{r_1}-\frac{\mu_2}{r_2} = C \ \leftarrow\ \text{Jacobi constant}
$$

This is an "energy like" constant:

the potential:

$$
U = \frac12\omega^2\left(x^2+y^2\right)+\frac{\mu_1}{r_1}+\frac{\mu_2}{r_2}
$$

then

$$
C = \underset{\underset{\text{KE}}{\uparrow}}{\tfrac12v^2}-\underset{\underset{\text{Potential}}{\uparrow}}{U} \qquad\qquad \text{Note } KE\geq0
$$

$$
\frac12v^2 = C+U\geq0
$$

$$
2C+\omega^2\left(x^2+y^2\right)+\frac{2\mu_1}{r_1}+\frac{2\mu_2}{r_2} > 0
$$

> [!aside]
> Study the energy plots based on this

Finally, using the potential $U$, recognize the EOM are

$$
\ddot x-2\omega\dot y = \frac{\partial U}{\partial x} \qquad \ddot y+2\omega\dot x = \frac{\partial U}{\partial y} \qquad \ddot z = \frac{\partial U}{\partial z}
$$

Thus

$$
\begin{Bmatrix}\ddot x-2\omega\dot y\\\ddot y+2\omega\dot x\\\ddot z\end{Bmatrix} = \frac{\partial U}{\partial\bar r}
$$

### Canonical units for CR3BP

$$
\mu = 1\,\frac{DU^2}{TU^2} \qquad r_{12} = 1\,DU \ \rightarrow\ \omega = \sqrt{\frac{\mu}{r_{12}^{\,3}}} = 1
$$

So the EOM:

$$
\ddot x-2\dot y = x-\frac{\mu_1}{r_1^{\,3}}\left(x-\alpha_1r_{12}\right)-\frac{\mu_2}{r_2^{\,3}}\left(x-\alpha_2r_{12}\right) = \frac{\partial U}{\partial x}
$$

$$
\ddot y+2x = y-\frac{\mu_1}{r_1^{\,3}}\,y-\frac{\mu_2}{r_2^{\,3}}\,y = \frac{\partial U}{\partial y}
$$

$$
\ddot z = -\frac{\mu_1}{r_1}\,z-\frac{\mu_2}{r_2}\,z = \frac{\partial U}{\partial z}
$$

### Stability of the Lagrange points

To assess stability, let's look at small perturbations of the equilibrium points. Define a state vector

$$
\bar s = \begin{Bmatrix}\bar r\\\bar v\end{Bmatrix} = \begin{Bmatrix}x\\y\\z\\\dot x\\\dot y\\\dot z\end{Bmatrix}
$$

in canonical units:

$$
\begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix} = \begin{Bmatrix}2\dot y\\-2\dot x\\0\end{Bmatrix}+\frac{\partial U}{\partial\bar r}
$$

let's consider perturbations: $x+\delta x \rightarrow \dot x+\delta\dot x \rightarrow \ddot x+\delta\ddot x$

$$
\begin{Bmatrix}\textcolor{red}{\cancel{\textcolor{black}{\ddot x}}}+\delta\ddot x\\\textcolor{red}{\cancel{\textcolor{black}{\ddot y}}}+\delta\ddot y\\\textcolor{red}{\cancel{\textcolor{black}{\ddot z}}}+\delta\ddot z\end{Bmatrix} = \begin{Bmatrix}2\left(\textcolor{red}{\cancel{\textcolor{black}{\dot y}}}+\delta\dot y\right)\\-2\left(\textcolor{red}{\cancel{\textcolor{black}{\dot x}}}+\delta\dot x\right)\\0\end{Bmatrix}+\left(\textcolor{red}{\cancel{\textcolor{black}{\frac{\partial U}{\partial\bar r}}}}+\frac{\partial^2U}{\partial r^2}\left(\partial r\right)+\textcolor{red}{\cancel{\textcolor{black}{HOT}}}\right)
$$

$$
\begin{Bmatrix}\delta\ddot x\\\delta\ddot y\\\delta\ddot z\end{Bmatrix} = \begin{Bmatrix}2\delta\dot y\\-2\delta\dot x\\0\end{Bmatrix}+\frac{\partial^2U}{\partial r^2}\,\partial r
$$

$$
\uparrow\qquad \frac{\partial^2U}{\partial r^2} = \begin{bmatrix}\dfrac{\partial^2U}{\partial x^2} & \dfrac{\partial^2U}{\partial x\partial y} & \dfrac{\partial^2U}{\partial x\partial z}\\ \dfrac{\partial^2U}{\partial y\partial x} & \dfrac{\partial^2U}{\partial y^2} & \dfrac{\partial^2U}{\partial y\partial z}\\ \cdot & \cdot & \cdot\end{bmatrix}
$$

Therefore,

$$
\delta\ddot{\bar s} = \begin{Bmatrix}\delta\dot x\\\delta\dot y\\\delta\dot z\\\delta\ddot x\\\delta\ddot y\\\delta\ddot z\end{Bmatrix} = \underbrace{\left[\begin{array}{ccc:ccc}0&0&0&1&0&0\\0&0&0&0&1&0\\0&0&0&0&0&1\\\hdashline & & &0&2&0\\ &\dfrac{\partial^2U}{\partial\bar r^2}& &-2&0&0\\ & & &0&0&0\end{array}\right]}_{A}\begin{Bmatrix}\delta x\\\delta y\\\delta z\\\delta\dot x\\\delta\dot y\\\delta\dot z\end{Bmatrix}
$$

Thus, $\delta\dot{\bar s} = A\,\delta\bar s$ → stability depends on the eigenvalues of $A$

Since $A$ is a constant matrix (eval @ equilibrium point), the solution is

$$
\delta\bar s = \sum_{i=1}^{6}\underset{\underset{\text{eigen vector}}{\uparrow}}{\varepsilon_i}\exp\left(\lambda_it\right)
$$

if $\text{Re}\left(\lambda_i\right)>0$ for any $\lambda_i$ → unstable

$$
\lambda = a+bi
$$

![[2026-11-30 fig14.svg]]

If we compute the eigenvalues for the earth moon system.

$$
\begin{array}{llll} & \overbrace{\text{Saddle}} & \overbrace{\text{Center}\qquad\quad} & \\ L_1 & \pm2.932 & \pm2.334i & \pm2.269i\\ L_2 & \pm2.159 & \pm1.863i & \pm1.786i\\ L_3 & \pm0.178 & \pm1.010i & \pm1.005i\\ & \underset{\text{unstable}}{\uparrow} & \underbrace{\qquad\qquad\qquad}_{\text{Ⓐ oscillate}} & \end{array}
$$

Ⓐ leads to planar periodic orbits (<span style="color:purple">Lyapunov</span>)

↳ can excite unstable subspace to depart vicinity of Lagrange points

↑ leads to stable/unstable manifolds

$$
\left.\begin{matrix}L_4\\L_5\end{matrix}\ \right|\ \ \pm0.954i \quad \pm0.298i \quad \pm0.999i \ \leftarrow\ \text{marginally stable}
$$

### Symmetries in the CR3BP

There are three symmetries of note,

1. Time reversal
2. Reflection across $z=0$ plane
3. Reflection across the $y=0$ plane when $y=0$ and $\dot x=\dot z=0$ (when $\bar v\perp y=0$ plane)

We can use this (3) to construct periodic orbits

![[2026-11-30 fig15.svg]]

### Periodic orbits in CR3BP

The dynamics of the CR3BP are more complicated than the 2BP. Do periodic orbits still exist? → Yes!

Consider again the state vector

$$
\bar s = \begin{Bmatrix}\bar r\\\bar v\end{Bmatrix} \ \rightarrow\ \dot{\bar s} = \begin{Bmatrix}\dot{\bar r}\\\dot{\bar v}\end{Bmatrix}
$$

Perturbations of the state at $t_0$ lead to perturbations at $t>t_0$ through the state transition matrix

$$
\bar s\left(t_0\right) \rightarrow \bar s\left(t\right) = \bar s\left(t_0\right)+\int\dot{\bar s}\,dt
$$

$$
\delta\bar s\left(t\right) = \underset{\underset{\text{STM}}{\uparrow}}{\Phi}\left(t,t_0\right)\delta\bar s\left(t_0\right)
$$

$$
\Phi\left(t,t_0\right) = \begin{bmatrix}\dfrac{\partial\bar r}{\partial\bar r_0} & \dfrac{\partial\bar r}{\partial\bar v_0}\\ \dfrac{\partial\bar v}{\partial r_0} & \dfrac{\partial\bar v}{\partial v_0}\end{bmatrix}
$$

to compute the STM, we recognize that

$$
\Phi\left(t_0,t\right) = I \ \leftarrow\ \text{initial condition}
$$

and integrate according to

$$
\dot\Phi = \underset{\underset{\text{same A as before}}{\uparrow}}{A}\,\Phi
$$

Which we can do along with integrating our state

$$
\dot{\bar s} = f_1\left(s,t\right) \qquad \dot\Phi = f_2\left(\Phi,\bar s,t\right)
$$

If $T$ is the period of your periodic orbit, $\Phi\left(t_0+T,t_0\right)$ is called the monodromy matrix.

We can look at the eigenvalues of the monodromy matrix

→ two eigenvalues are $\lambda_5,\lambda_6 = 1$

→ the others appear in pairs:

$$
\lambda_2 = \frac{1}{\lambda_1} \quad \text{and} \quad \lambda_4 = \frac{1}{\lambda_3} \qquad \text{(complex conjugate pairs)}
$$

Such that if eigenvalues are real, there is both a stable and unstable subspace

To find a periodic orbit, you can use a differential correction scheme to get $\bar s\left(t_0+T\right) = s\left(t_0\right)$

![[2026-11-30 fig16.svg]]

$$
\delta\bar s\left(t_0\right) = \Phi^{-1}\left(t,t_0\right)\delta\bar s\left(t\right)
$$

$$
\downarrow\ \text{iterate}
$$

$$
\underset{k+1}{\bar s\left(t_0\right)} = \underset{k}{\bar s\left(t\right)}+\delta\bar s\left(t_0\right)
$$

### Spacecraft relative motion

Consider the case of two spacecraft orbiting a central body:

![[2026-11-30 fig17.svg]]

we wish to study the relative motion of the deputy with respect to the chief

→ When the two (or more) spacecraft coordinate to maintain a specific geometry, we call that formation flying.

→ When the vehicles are close to one another, we call it proximity operations (prox ops)

Observe:

$$
\delta\bar r = \bar r-\bar r_c
$$

$$
\delta\ddot{\bar r} = \ddot{\bar r}-\ddot{\bar r}_c \quad \text{(assume 2BP)} \ \rightarrow\ \delta\ddot{\bar r} = -\frac{\mu}{r^3}\,\bar r+\frac{\mu}{r_c^{\,3}}\,\bar r_c
$$

good solution to diff e when chief is in nearly circular orbit and $\delta r$ is small:

Euler-Hill or Clohessy-Wiltshire equations (CW eqs)

Assume two body motion, chief in circular orbit, deputy and chief are close to each other.

![[2026-11-30 fig18.svg]]

define the "CW frame" as an RTN frame where

- $x: \hat e_r$ → radial
- $y: \hat e_t$ → tangential
- $z: \hat e_n$ → chief Ang. Mom. vector

Our derivatives are in a rotating frame, so we need the transport theorem

$$
{}^{I}\delta\dot{\bar r} = {}^{C}\delta\dot{\bar r}+\bar\omega\times{}^{I}\delta\bar r
$$

$$
{}^{I}\delta\ddot{\bar r} = \frac{{}^{C}d}{dt}\left({}^{I}\delta\dot{\bar r}\right)+\bar\omega\times{}^{I}\delta\dot{\bar r}
$$

$$
= {}^{C}\delta\ddot{\bar r}+\underset{\textcolor{red}{0\ \text{because chief is in circular orbit}}}{\textcolor{red}{\cancel{\textcolor{black}{\dot{\bar\omega}\times\delta\bar r}}}}+2\bar\omega\times\delta\dot{\bar r}+\bar\omega\times\left(\bar\omega\times\bar r\right)
$$

$$
\bar\omega = \begin{Bmatrix}0\\0\\n\end{Bmatrix},\quad n = \sqrt{\frac{\mu}{a^3}}
$$

$$
{}^{C}\delta\ddot{\bar r} = \begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix} \qquad 2\bar\omega\times\delta\dot{\bar r} = \begin{Bmatrix}-2n\,\delta\dot y\\2n\,\delta\dot x\\0\end{Bmatrix} \qquad \bar\omega\times\left(\bar\omega\times\bar r\right) = \begin{Bmatrix}-n^2\delta x\\-n^2\delta y\\0\end{Bmatrix}
$$

Combining so far:

$$
{}^{I}\delta\ddot{\bar r} = \begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix}+\begin{Bmatrix}-2n\,\delta\dot y\\2n\,\delta\dot x\\0\end{Bmatrix}+\begin{Bmatrix}-n^2\delta x\\-n^2\delta y\\0\end{Bmatrix} = \underbrace{-\frac{\mu}{r^3}\,\bar r+\frac{\mu}{r_c^{\,3}}\,\bar r_c}_{\text{deputy and chief are close, so }\delta r\text{ is small}}
$$

$$
\bar r = \bar r_c+\delta\bar r
$$

$$
-\frac{\mu}{r^3}\,\bar r = -\frac{\mu}{r_c^{\,3}}\,\bar r+\frac{d}{d\bar r}\left[-\frac{\mu}{r^3}\,\bar r\right]_{r_c}\delta\bar r+\textcolor{red}{\cancel{\textcolor{black}{H.O.T}}}
$$

> [!aside]
> Aside:
>
> $$
> \frac{d}{d\bar r}\left(\frac{1}{r^3}\right) = \frac{d}{dr}\underbrace{\left(\bar r^T\bar r\right)}_{r^2}{}^{-3/2} = -\frac32\left(\bar r^T\bar r\right)^{-\frac52}+2\bar r^T = \frac{-3}{r^5}\,\bar r^T
> $$

<span style="color:red">↙</span>

$$
\frac{d}{dr}\left[-\frac{\mu}{r^3}\,\bar r\right] = -\mu\bar r\,\frac{d}{d\bar r}\left(\frac{1}{r^3}\right)-\frac{\mu}{r^3}\underbrace{\frac{d}{d\bar r}\left(\bar r\right)}_{\textcolor{red}{\bar{\bar I}}} = -\frac{\mu}{r^3}\,I+\frac{3\mu}{r^5}\,\bar r\bar r^T
$$

$$
\bar r_c = \begin{Bmatrix}r_c\\0\\0\end{Bmatrix} \ \rightarrow\ \bar r_c\bar r_c^{\,T} = \begin{bmatrix}r_c^2&0&0\\0&0&0\\0&0&0\end{bmatrix} \qquad \frac{\mu}{r^3} = n^2
$$

thus,

$$
\frac{d}{d\bar r}\left[-\frac{\mu}{r^3}\,\bar r\right] = -n^2\,\bar{\bar I}+\begin{bmatrix}3n^2&0&0\\0&0&0\\0&0&0\end{bmatrix}
$$

So,

$$
\frac{d}{d\bar r}\left[-\frac{\mu}{r^3}\,\bar r\right]\delta\bar r = \begin{Bmatrix}-n^2\delta x+3n^2\delta x\\-n^2\delta y\\-n^2\delta z\end{Bmatrix}
$$

$$
{}^{I}\delta\ddot{\bar r} = \textcolor{red}{\cancel{\textcolor{black}{-\frac{\mu}{r_c^{\,3}}\,\bar r_c}}}+\begin{Bmatrix}-n^2\delta x+3n^2\delta x\\-n^2\delta y\\-n^2\delta z\end{Bmatrix}+\textcolor{red}{\cancel{\textcolor{black}{\frac{\mu}{r_c^{\,3}}\,\bar r_c}}}
$$

put it all together

$$
\begin{Bmatrix}\ddot x\\\ddot y\\\ddot z\end{Bmatrix}+\begin{Bmatrix}-2n\,\delta\dot y\\2n\,\delta\dot x\\0\end{Bmatrix}+\begin{Bmatrix}\textcolor{red}{\cancel{\textcolor{black}{-n^2\delta x}}}\\\textcolor{red}{\cancel{\textcolor{black}{-n^2\delta y}}}\\0\end{Bmatrix} = \begin{Bmatrix}\textcolor{red}{\cancel{\textcolor{black}{-n^2\delta x}}}+3n^2\delta x\\\textcolor{red}{\cancel{\textcolor{black}{-n^2\delta y}}}\\-n^2\delta z\end{Bmatrix}
$$

CW EOM

$$
\boxed{\begin{aligned}\delta\ddot x-2n\,\delta\dot y-3n^2\delta x &= 0\\ \delta\ddot y+2n\,\delta\dot x &= 0\\ \delta\ddot z+n^2\delta z &= 0\end{aligned}}
$$

system of ODEs

$$
\delta\ddot x = 2n\,\delta\dot y-3n^2\delta x
$$

$$
\delta\ddot y = -2n\,\delta\dot x
$$

$$
\delta\ddot z = -n^2\delta z
$$

rewrite in statespace

$$
\bar s = \begin{Bmatrix}\delta\bar r\\\delta\dot{\bar r}\end{Bmatrix} \ \rightarrow\ \dot{\bar s} = \begin{Bmatrix}\delta\dot{\bar r}\\\delta\ddot{\bar r}\end{Bmatrix}
$$

$$
\begin{Bmatrix}\delta\dot x\\\delta\dot y\\\delta\dot z\\\delta\ddot x\\\delta\ddot y\\\delta\ddot z\end{Bmatrix} = \underbrace{\left[\begin{array}{ccc:ccc}0&0&0&1&0&0\\0&0&0&0&1&0\\0&0&0&0&0&1\\\hdashline 3n^2&0&0&0&2n&0\\0&0&0&-2n&0&0\\0&0&-n^2&0&0&0\end{array}\right]}_{A}\begin{Bmatrix}\delta x\\\delta y\\\delta z\\\delta\dot x\\\delta\dot y\\\delta\dot z\end{Bmatrix} \ \rightarrow\ \delta\dot{\bar s} = A\,\delta\bar s
$$

We can solve the system of differential equations

$$
\delta\bar s\left(t\right) = \Phi\left(t,t_0\right)\delta\bar s\left(t_0\right)
$$

$$
\Phi = \begin{bmatrix}\Phi_{rr}&\Phi_{rv}\\\Phi_{vr}&\Phi_{vv}\end{bmatrix}
$$

$$
\Phi_{rr} = \begin{bmatrix}4-3\cos\left(nt\right)&0&0\\6\left(\sin\left(nt\right)-nt\right)&1&0\\0&0&\cos\left(nt\right)\end{bmatrix}
$$

$$
\Phi_{rv} = \frac1n\begin{bmatrix}\sin\left(nt\right)&2\left(1-\cos\left(nt\right)\right)&0\\2\left(\cos\left(nt\right)-1\right)&4\sin\left(nt\right)-3nt&0\\0&0&\sin\left(nt\right)\end{bmatrix}
$$

$$
\Phi_{vr} = \begin{bmatrix}3n\sin\left(nt\right)&0&0\\6n\left(\cos\left(nt\right)-1\right)&0&0\\0&0&-n\sin\left(nt\right)\end{bmatrix}
$$

$$
\Phi_{vv} = \begin{bmatrix}\cos\left(nt\right)&2\sin\left(nt\right)&0\\-2\sin\left(nt\right)&4\cos\left(nt\right)-3&0\\0&0&\cos\left(nt\right)\end{bmatrix}
$$

There are periodic relative orbits, such as the "football orbit"

To get this, suppose we enforce the initial condition $2\dot x_0 = ny_0 \rightarrow \dot x_0 = \dfrac n2\,y_0$

$$
\delta s_0 = \begin{Bmatrix}0\\y_0\\0\\\frac n2y_0\\0\\0\end{Bmatrix} \qquad\qquad \delta\bar s\left(t\right) = \Phi\left(t,t_0\right)\delta\bar s\left(t_0\right)
$$

$$
\delta\bar s\left(t\right) = \begin{Bmatrix}0+\frac{y_0}{2}\sin\left(nt\right)\\\textcolor{red}{\cancel{\textcolor{black}{y_0}}}+y_0\left(\cos\left(nt\right)\textcolor{red}{\cancel{\textcolor{black}{-1}}}\right)\\0+0\\0+\frac n2y_0\cos\left(nt\right)\\0-ny_0\left(\sin\left(nt\right)\right)\\0+0\end{Bmatrix} = \begin{Bmatrix}\frac{y_0}{2}\sin\left(nt\right)\\y_0\cos\left(nt\right)\\0\\\frac n2y_0\cos\left(nt\right)\\-\frac n2y_0\sin\left(nt\right)\\0\end{Bmatrix}\ \textcolor{red}{\begin{matrix}\left.\begin{matrix}\\\\\\\end{matrix}\right\}\text{pos}\\\left.\begin{matrix}\\\\\\\end{matrix}\right\}\text{vel}\end{matrix}}
$$

![[2026-11-30 fig19.svg]]

We can also use this for targeting...

$$
\delta\bar s\left(t\right) = \underset{\uparrow}{\Phi}\left(t,t_0\right)\delta\bar s\left(t_0\right)
$$

$\Phi$ is invertible, so

$$
\delta\bar s\left(t_0\right) = \Phi^{-1}\left(t,t_0\right)\delta\bar s\left(t\right)
$$

> [!aside]
> We are done
>
> - More comprehensive than exam 2
> - Maybe a conceptual for CR3BP
> - interplanetary transfer
> - 2 body
> - Rocket equation → Δv → how much propellant
> - Comprehensive in that you need to know the basics but not easy
> - no exotic staging
>
> Not much on CR3BP and relative motion
>
> !! interplanetary transfers, flybys, and patched conics ← largest question

---

in class example patched conic

![[2026-11-30 fig20.svg]]

Lambert or Hohmann

$V_{t1}$ and $V_{t2}$

![[2026-11-30 fig21.svg]]

then solve 2BP

![[2026-11-30 fig22.svg]]

![[2026-11-30 fig23.svg]]

find $\Delta\rightarrow h\rightarrow\varepsilon$, flyby or crash or capture