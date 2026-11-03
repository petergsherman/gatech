---
note_type: running-notes
course: AE6353
tags:
- gt
- notes/running
permalink: brain/ae6353-orbital-mechanics/ae6353-running-notes
---

# 2026-08-24

*Source: [[8-24-2026 rough notes.pdf]] · Refined: [[2026-08-24 refined notes]]*

> [!aside]
> order *Fundamentals of Astrodynamics* 2nd ed. <span style="color:purple">— reminder to order the textbook (Bate, Mueller & White is the standard "Fundamentals of Astrodynamics" 2nd ed.)</span>

Comments: We look at the motion of bodies in space
→ Focus on translational motion (particles)
→ attitude dynamics is AE 6356

Almost everything we do has roots in the ==n-body problem==

### N-Body problem

- described by Newton in 1687
- much of what we need centers around a few key results:

1. <u style="text-decoration-color:#1a73e8"><b>Newton's Second Law</b></u>: Time rate of change of linear momentum is proportional to the force applied

$$
\dot{\bar{p}} = \frac{d}{dt}(m\bar{v}) = \textcolor{red}{\cancel{\dot{m}\bar{v}}}^{\,\textcolor{red}{0}} + \underbrace{m\dot{\bar{v}}}_{m\bar{a}} \quad\Rightarrow\quad \dot{\bar{p}} = m\bar{a}
$$

$\textcolor{red}{\text{when } \dot{m} = 0}$

$$
\bar{F} = \dot{\bar{p}} = m\bar{a}
$$

★ <mark style="background:#aecbfa">Note: This law is only valid in an inertial frame</mark>
→ <mark>Frame that is not rotating or accel<span style="color:purple">erat</span>ing</mark> — A frame in which forces on particles cause no acceleration

> [!aside]
> Brush up on Kinematics and Reynolds transport

2. **Newton's Law of Universal Gravitation**: The gravitational attraction force between two objects is proportional to their masses and inversely to the distance between them.

$$
F = G\,\frac{m_1 m_2}{r^2} \qquad G = 6.674\times 10^{-11}\ \frac{\mathrm{N\,m^2}}{\mathrm{kg^2}}
$$

![[2026-08-24 fig1.svg]]

$$
\bar{r}_{12} = \bar{r}_2 - \bar{r}_1
$$

$\bar{F}_{12}$ at $m_1$, due to $m_2$

$$
\bar{F}_{12} = G\,\frac{m_1 m_2}{r_{12}^{\,2}}\,\frac{\bar{r}_{12}}{r_{12}}, \qquad r_{12} = \lVert \bar{r}_{12} \rVert
$$

$$
\bar{F}_{12} = G\,\frac{m_1 m_2}{r_{12}^{\,3}}\,\bar{r}_{12}
$$

likewise:

$$
\bar{F}_{21} = G\,\frac{m_1 m_2}{r_{21}^{\,3}}\,\bar{r}_{21} \quad\Rightarrow\quad \bar{F}_{12} + \bar{F}_{21} = 0
$$

From this we obtain a pair of equations:

$$
m_1: \quad \bar{F}_{12} = G\,\frac{m_1 m_2}{r_{12}^{\,3}}\,\bar{r}_{12} = G\,\frac{m_1 m_2}{\lVert \bar{r}_2 - \bar{r}_1 \rVert^{3}}\,(\bar{r}_2 - \bar{r}_1) = m_1 \ddot{\bar{r}}_1
$$

$$
m_2: \quad \bar{F}_{21} = G\,\frac{m_1 m_2}{\lVert \bar{r}_1 - \bar{r}_2 \rVert^{3}}\,(\bar{r}_1 - \bar{r}_2) = m_2 \ddot{\bar{r}}_2
$$

<span style="color:#1a73e8">6 second-order differential equations</span>

> [!aside]
> $\textcolor{red}{\ddot{x} + x - 3 = 0 \quad \text{— second order}}$
> $\textcolor{green}{\dot{v} + x - 3 = 0 \quad \text{— first order}}$

12 degrees of freedom, so we need 12 constants of integration

Generally: $6N$ DOFs for $N$-bodies

Let's generalize these laws for the N-body problem:

![[2026-08-24 fig2.svg]]

$\textcolor{red}{\bar{r}_{12} = \bar{r}_2 - \bar{r}_1, \quad \bar{r}_{1k} = \bar{r}_k - \bar{r}_1, \quad \vdots}$

For the $i^{\text{th}}$ body of the system:

$$
\bar{F}_i = G \sum_{\substack{i=1 \\ j \neq i}}^{\textcolor{purple}{N}} \frac{m_i m_j}{r_{ij}^{\,3}}\,\bar{r}_{ij}, \quad \text{where} \quad \sum_{i=1}^{N} \bar{F}_i = 0
$$
Is there enough info for a closed-form solution for $n \ge 2$?

Let's assume all particles have a constant mass, $\dot{m}_i = 0$.

We can apply Newton's second law:

$$
\sum \bar{F}_i = \sum m_i \ddot{\bar{r}}_i = 0
$$

since $\frac{d}{dt} m = 0$

$$
\frac{d^2}{dt^2}\left(\sum m_i \bar{r}_i\right) = 0
$$

Let's define the center of mass as $\bar{r}_{cm} = \dfrac{\sum m_i \bar{r}_i}{\sum m_i}$ and $\sum m_i \neq 0$

$$
\frac{d^2}{dt^2}\left(\left(\sum m_i\right)\bar{r}_{cm}\right) = \sum m_i\,\frac{d^2}{dt^2}\,\bar{r}_{cm} = 0
$$

$\textcolor{red}{\sum m_i \text{: not } 0 \qquad \tfrac{d^2}{dt^2}\bar{r}_{cm} \text{: must be zero}}$

$\ddot{\bar{r}} = 0$ → system COM cannot accelerate

$\dot{\bar{r}}_{cm} = \bar{c}_1$ → linear momentum of the system is conserved

$\bar{r}_{cm} = \bar{c}_1 t + \bar{c}_2$ → system COM can move with constant velocity

Knowing $\bar{r}_{cm}(t_0)$ and $\dot{\bar{r}}_{cm}(t_0)$: you know 6 constants of integration ($\bar{c}_1$ and $\bar{c}_2$) associated with conservation to <span style="color:purple">(likely "of")</span> the system's linear momentum.

Also consider angular momentum: look at torque…

$$
\sum \bar{r}_i \times \bar{F}_i \qquad \text{consider } n = 2
$$

$$
\bar{r}_1 \times \bar{F}_1 + \bar{r}_2 \times \bar{F}_2
= \bar{r}_1 \times \frac{G m_1 m_2}{r_{12}^{\,3}}(\bar{r}_2 - \bar{r}_1)
+ \bar{r}_2 \times \frac{G m_1 m_2}{r_{21}^{\,3}}(\bar{r}_1 - \bar{r}_2)
$$

$$
= \frac{G m_1 m_2}{r_{13}^{\,3}}\left(\bar{r}_1 \times \bar{r}_2 - \textcolor{red}{\cancel{\bar{r}_1 \times \bar{r}_1}}^{\,\textcolor{red}{0}} + \bar{r}_2 \times \bar{r}_1 - \textcolor{red}{\cancel{\bar{r}_2 \times \bar{r}_2}}^{\,\textcolor{red}{0}}\right)
$$
$\textcolor{green}{(-)}$ <span style="color:purple">— the green ink links r̄₁ × r̄₂ and r̄₂ × r̄₁: they are negatives of each other</span>

$$
= \bar{0} \qquad \text{In general…} \quad \sum \bar{r}_i \times \bar{F}_i = \bar{0}
$$

# 2026-08-26

*Source: [[08-26-2026 - OM rough notes.pdf]] · Refined: [[2026-08-26 refined notes]]*

Since $\bar{F}_i = m_i \ddot{\bar{r}}_i$

$$
\underbrace{\bar{r}_1 \times (m_1 \ddot{\bar{r}}_1) + \ldots + \bar{r}_n \times (m_n \ddot{\bar{r}}_n)}_{\textcolor{red}{0}} + \sum m_i \left(\bar{v}_i \times \bar{r}_i\right) = 0
$$

recall $\dfrac{d}{dt}(\bar{a}\times\bar{b}) = \dot{\bar{a}}\times\bar{b} + \bar{a}\times\dot{\bar{b}}$

$$
\frac{d}{dt}\left[\, m_1 \bar{r}_1\times\dot{\bar{r}}_1 + \ldots + m_n\bar{r}_n\times\dot{\bar{r}}_n \,\right] = 0
$$

<span style="color:#1a73e8">↰ d/dt of this is the top equation</span>

integrate

$$
m_1\bar{r}_1\times\dot{\bar{r}}_1 + \ldots + m_n\bar{r}_n\times\dot{\bar{r}}_n = \bar{C}_3
$$

$$
= \sum m_i\,\bar{r}_i\times\dot{\bar{r}}_i = \sum m_i\,\bar{r}_i\times\bar{v}_i = \bar{C}_3
$$

→ Total angular momentum is conserved. (constant)

Three constants of integration ($\bar{C}_3$) from the initial conditions $\bar{r}_i$ and $\dot{\bar{r}}_i$

### Energy

Now consider the total energy of the system.

$$
\mathcal{E} = \underset{\textcolor{red}{\uparrow\ \text{Kinetic}}}{T} + \underset{\textcolor{red}{\uparrow\ \text{potential}}}{V}
$$

Kinetic energy: $T = \dfrac{1}{2}\displaystyle\sum m_i v_i^{\,2} = \dfrac{1}{2}\displaystyle\sum m_i\,\dot{\bar{r}}_i\cdot\dot{\bar{r}}_i$

$\textcolor{red}{\dot{\bar{r}}^{\mathsf{T}}\dot{\bar{r}}\ \text{(assuming column vectors)}}$ <span style="color:purple">— the red note points at the dot product</span>

Potential energy: $V = -G\,\dfrac{m_1 m_2}{r}$

$$
\Delta PE = -W = \int F\,dr \ \leftarrow\ \text{gravity is conservative force, so } W \text{ is independent on the path taken}
$$

> [!aside]
> $V = -\dfrac{1}{2}G\displaystyle\sum_{i=1}^{N}\sum_{\substack{j=1\\ j\neq i}}^{N}\frac{m_i m_j}{r_{ij}}$ (For $N$-bodies)
>
> $\textcolor{red}{\uparrow\ \text{potential function}}$
>
> $\bar{F}_i = -\nabla_{\bar{r}_i}V = -\dfrac{\partial V}{\partial \bar{r}_i}$

Now, $\bar{F}_i = m_i\ddot{\bar{r}}_i$ — dot $\dot{\bar{r}}$ on both sides

$$
\sum \dot{\bar{r}}_i\cdot\bar{F}_i = \underbrace{\sum m_i\,\dot{\bar{r}}_i\cdot\ddot{\bar{r}}_i}_{\uparrow}
$$

$$
\sum\dot{\bar{r}}_i\cdot(-\nabla V) = \sum\frac{d}{dt}\left[\frac{1}{2} m_i\,\dot{\bar{r}}_i\cdot\dot{\bar{r}}_i\right] \ \longrightarrow\ \frac{1}{2} m_i\,\ddot{\bar{r}}\cdot\dot{\bar{r}}_i + \frac{1}{2} m_i\,\dot{\bar{r}}_i\cdot\ddot{\bar{r}}_i
$$

<span style="color:purple">— a red arrow in the notes ties this product-rule expansion back to the braced sum above</span>

$$
\underbrace{-\sum \frac{d\bar{r}_i}{dt}\,\frac{\partial V}{\partial \bar{r}_i}}_{=\ -\dot{V}} = \underbrace{\frac{d}{dt}\sum\left[\frac{1}{2} m_i\,\dot{\bar{r}}_i\cdot\dot{\bar{r}}_i\right]}_{=\ \dot{T}}
$$

So, $-\dot{V} = \dot{T} \ \rightarrow\ \dot{T} + \dot{V} = 0$

integrate…

$$
\boxed{\ T + V = C_4\ }
$$

Total energy is conserved

In summary, we have 10 constants of integration

$$
\text{Total linear momentum:}\quad \left.\begin{aligned}\dot{\bar{r}}_{cm} &= \bar{C}_1\\ \bar{r}_{cm} &= \bar{C}_1 t + \bar{C}_2\end{aligned}\right\}\ \bar{C}_1\ \text{and}\ \bar{C}_2 = 6\ \text{constants}
$$

$$
\text{Total momentum:}\quad \sum\left(m_i\,\bar{r}_i\times\dot{\bar{r}}_i\right) = \bar{C}_3 \ \rightarrow\ C_3 = 3\ \text{constants}
$$

$$
\text{Total energy:}\quad \mathcal{E} = T+V = C_4 \ \longrightarrow\ C_4 = 1\ \text{constant}
$$

There are $6N$ equations of motion for the n-body problem

For $N=2$: $\quad 6n = 12 > 10 \quad$ So what?

Remember: General analytical solution does not exist
↳ But some special cases do have analytical solutions
↳ We can simulate/propagate the EOM from I.C.s
↳ Constants of motion must be satisfied at all times
 ↳ Allowable motion is constrained

### Two body problem

Suppose we have a system of only two bodies and wish to describe the motion of one body <u>relative to</u> the other.

Assume:
1. Only two bodies
2. Only gravitational forces
3. Spherical mass distributions

![[2026-08-26 fig1.svg]]

$$
\bar{F}_1 = \textcolor{red}{\cancel{m_1}}\,\ddot{\bar{r}}_1 = G\,\frac{\textcolor{red}{\cancel{m_1}}\,m_2}{r_{12}^{\,3}}\,\bar{r}_{12}
$$

$$
\bar{F}_2 = \textcolor{red}{\cancel{m_2}}\,\ddot{\bar{r}}_2 = G\,\frac{m_1\,\textcolor{red}{\cancel{m_2}}}{r_{12}^{\,3}}\,\left(-\bar{r}_{12}\right)
$$

$$
\bar{r}_{12} = \bar{r}_2 - \bar{r}_1
$$

$$
\ddot{\bar{r}} = \ddot{\bar{r}}_2 - \ddot{\bar{r}}_1
$$

$$
\ddot{\bar{r}}_{12} = \ddot{\bar{r}}_2 - \ddot{\bar{r}}_1 = -\frac{Gm_1}{r_{12}^{\,3}}\,\bar{r}_{12} - \frac{Gm_2}{r_{12}^{\,3}}\,\bar{r}_{12} = \frac{-G(m_1+m_2)}{r_{12}^{\,3}}\,\bar{r}_{12}
$$

Typically $m_1 \gg m_2$. Thus, $\bar{r}_{12} \approx \dfrac{-Gm_1}{r_{12}^{\,3}}\,\bar{r}_{12}$ $\qquad \textcolor{red}{Gm_1 = \mu}$

Since there are only two bodies… $\bar{r}_{12} = \bar{r}$

Thus,

$$
\boxed{\ \ddot{\bar{r}} = -\frac{\mu}{r^3}\,\bar{r} \quad\text{or}\quad \ddot{\bar{r}} = -\frac{\mu}{r^2}\,\hat{r}\ } \qquad \hat{r} = \frac{\bar{r}}{r} \qquad r = \lVert\bar{r}\rVert
$$

### Specific energy

The specific energy is the total energy divided by the mass

$$
\mathcal{E} = \frac{KE + PE}{m_2} = \frac{T+V}{m_2} \qquad T = \frac{1}{2}m_2 v^2 \qquad V = -\frac{G m_1 m_2}{r}
$$

$$
\mathcal{E} = \frac{1}{\textcolor{red}{\cancel{m_2}}}\left[\frac{1}{2}\,\textcolor{red}{\cancel{m_2}}\,v^2 - \frac{G m_1\,\textcolor{red}{\cancel{m_2}}}{r}\right] = \frac{v^2}{2} - \frac{\mu}{r}
$$

$$
\boxed{\ \mathcal{E} = \frac{v^2}{2} - \frac{\mu}{r} \quad \text{Vis-viva equation}\ } \qquad \frac{d\mathcal{E}}{dt} = 0\ \text{ to show conserved}
$$

### Specific angular momentum

Recall that angular momentum is

$$
\bar{H} = \bar{r}\times(m\bar{v}) = \bar{r}\times m\dot{\bar{r}} \qquad \text{So,}\quad \bar{h} = \frac{\bar{H}}{m} = \frac{1}{m}\left(\bar{r}\times m\bar{v}\right) = \bar{r}\times\bar{v}
$$

![[2026-08-26 fig2.svg]]

Generally allows us to relate the magnitude of $\bar{h}$ to $\bar{r}$ and $\bar{v}$

$$
\lVert\bar{a}\times\bar{b}\rVert = \lVert\bar{a}\rVert\,\lVert\bar{b}\rVert\,\sin\theta_{ab}
$$

$$
h = \lVert\bar{r}\times\bar{v}\rVert = rv\sin\phi = rv\cos\gamma
$$

### Review on Kinematics

$$
\begin{array}{ll}
\text{Translational:} & \text{rotational:}\\[2pt]
v = v_0 + at & \omega = \omega_0 + \alpha t\\
x = x_0 + vt + \tfrac{1}{2}at^2 & \theta = \theta_0 + \omega t + \tfrac{1}{2}\alpha t^2\\
v^2 = v_0^{\,2} + 2a(x-x_0) & \omega^2 = \omega_0^{\,2} + 2\alpha(\theta - \theta_0)\\
x = x_0 + \tfrac{1}{2}(v+v_0)t & \theta = \theta_0 + \tfrac{1}{2}(\omega+\omega_0)t
\end{array}
$$

$$
\begin{array}{ll}
\bar{r} = x\hat{\imath} + y\hat{\jmath} + z\hat{k} & \bar{r} = r\,\hat{e}_r\\
\bar{v} = \bar{r} = \dot{x}\hat{\imath} + \dot{y}\hat{\jmath} + \dot{z}\hat{k} & \bar{\omega} = \dot{\bar{r}} = \dot{r}\,\hat{e}_r + r\dot{\theta}\,\hat{e}_\theta\\
\bar{a} = \dot{\bar{v}} = \ddot{\bar{r}} = \ddot{x}\hat{\imath} + \ddot{y}\hat{\jmath} + \ddot{z}\hat{k} & \bar{\alpha} = \dot{\bar{\omega}} = \ddot{\bar{r}} = \left[\ddot{r} - r\dot{\theta}^2\right]\hat{e}_r + \left[2\dot{r}\dot{\theta} - r\ddot{\theta}\right]\hat{e}_\theta
\end{array}
$$

# 2026-08-31

*Source: [[08-31-2026 - om rough notes.pdf]] · Refined: [[2026-08-31 refined notes]]*

Generally allows us to relate the magnitude of $\bar{h}$ to $\bar{r}$ and $\bar{v}$

$$
\left\| \bar{a}\times\bar{b} \right\| = \left\| \bar{a} \right\| \left\| \bar{b} \right\| \sin\theta_{ab}
$$

$$
h = \left\| \bar{r}\times\bar{v} \right\| = rv\sin\phi = rv\cos\gamma
$$

Specific angular momentum is conserved…

$$
\frac{d\bar{h}}{dt} = 0
$$

$$
= \frac{d}{dt}\left(\bar{r}\times\bar{v}\right) = \frac{d}{dt}\left(\bar{r}\times\dot{\bar{r}}\right) = \underbrace{\dot{\bar{r}}\times\dot{\bar{r}}}_{\textcolor{red}{\bar{0}}} + \bar{r}\times\ddot{\bar{r}} = \underbrace{\bar{r}\times\left(-\frac{\mu}{r^{3}}\right)\bar{r}}_{\textcolor{red}{\text{also }\bar{0}}}
$$

Thus… $\dfrac{d\bar{h}}{dt} = 0$ so angular momentum is conserved.

### Trajectory equation

$$
r = \frac{p}{1+e\cos\theta}
$$

Our objective is to solve the two-body EOM.

$$
\ddot{\bar{r}} = -\frac{\mu}{r^3}\bar{r} \qquad \text{or} \qquad \ddot{\bar{r}} = -\frac{\mu}{r^2}\hat{r}\ , \qquad \hat{r} = \frac{\bar{r}}{r} \qquad r = \left\|\bar{r}\right\|
$$

Using our knowledge that $\bar{h}$ is constant,

Therefore, take the cross product of the EOM with $\bar{h}$

$$
\ddot{\bar{r}}\times\bar{h} = -\frac{\mu}{r^3}\bar{r}\times\bar{h} = -\frac{\mu}{r^3}\bar{r}\times\left(\bar{r}\times\dot{\bar{r}}\right)
$$

recall: $\bar{h}$ is constant and $\bar{A}\times\left(\bar{B}\times\bar{C}\right) = \bar{B}\left(\bar{A}\cdot\bar{C}\right) - \bar{C}\left(\bar{A}\cdot\bar{B}\right)$

> [!aside]
> $h$ is constant

$$
\frac{d}{dt}\left(\dot{\bar{r}}\times\bar{h}\right) = -\frac{\mu}{r^3}\left[\ \underbrace{\left(\bar{r}\cdot\dot{\bar{r}}\right)}_{\textcolor{red}{\downarrow}}\bar{r} \ -\ \underbrace{\left(\bar{r}\cdot\bar{r}\right)}_{\textcolor{red}{r^2}}\dot{\bar{r}}\ \right]
$$

$$
\textcolor{red}{r = \left\|r\right\|}
$$

$$
\textcolor{red}{\dot{r} = \frac{d}{dt}\left\|\bar{r}\right\| = \frac{d}{dt}\left[\bar{r}\cdot\bar{r}\right]^{1/2} = \frac{1}{2}\left(\bar{r}\cdot\bar{r}\right)^{-1/2}\frac{d}{dt}\left(\bar{r}\cdot\bar{r}\right)}
$$

$$
\textcolor{red}{= \frac{1}{2}\left(\bar{r}\cdot\hat{r}\right)^{-1/2}\left(\dot{\bar{r}}\cdot\bar{r} + \bar{r}\cdot\dot{\bar{r}}\right)}
$$

$$
\textcolor{red}{= \frac{1}{2}\left(\frac{1}{r}\right)2\,\bar{r}\cdot\dot{\bar{r}} = \frac{1}{r}\left(\hat{r}\cdot\dot{\bar{r}}\right)}
$$

$$
\textcolor{red}{\dot{r} \neq v}
$$

$$
\textcolor{red}{\dot{r} = \frac{1}{r}\left(\bar{r}\cdot\dot{\bar{r}}\right) \ \Longrightarrow\ \underline{\underline{r\dot{r} = \bar{r}\cdot\dot{\bar{r}}}}}
$$

![[2026-08-31 fig1.svg]]

$$
\dot{r} = \hat{r}\cdot\dot{\bar{r}}
$$

$$
\dot{r} = \frac{\bar{r}\cdot\dot{\bar{r}}}{r}
$$

$$
\frac{d}{dt}\left(\dot{\bar{r}}\times\bar{h}\right) = \frac{-\mu}{r^3}\left(r\dot{r}\,\bar{r} - r^2\dot{\bar{r}}\right) = -\mu\left(\frac{\dot{r}}{r^2}\bar{r} - \frac{1}{r}\dot{\bar{r}}\right)
$$

Let's try to make some geometric sense of this…

$$
\frac{d}{dt}\left(\hat{r}\right) = \frac{d}{dt}\left(\frac{\bar{r}}{r}\right) = \frac{d}{dt}\left(\bar{r}\cdot\bar{r}\right)^{-1/2}\bar{r}
$$

$$
= -\frac{1}{2}\underbrace{\left(\bar{r}\cdot\bar{r}\right)^{-3/2}}_{\textcolor{red}{1/r^{3}}}\underbrace{\underbrace{\left(\dot{\bar{r}}\cdot\bar{r} + \bar{r}\cdot\dot{\bar{r}}\right)}_{\textcolor{red}{\left(2\bar{r}\cdot\dot{\bar{r}}\right)}}}_{\textcolor{red}{r\dot{r}}}\bar{r} \ +\ \underbrace{\left(\bar{r}\cdot\bar{r}\right)^{-1/2}}_{\textcolor{red}{1/r}}\dot{\bar{r}}
$$

$$
= -\frac{\dot{r}}{r^2}\bar{r} + \frac{1}{r}\dot{\bar{r}}
$$

Substituting…

$$
\frac{d}{dt}\left(\dot{\bar{r}}\times\bar{h}\right) = \mu\frac{d}{dt}\left(\frac{\bar{r}}{r}\right)
$$

Integrate both sides…

$$
\dot{\bar{r}}\times\bar{h} = \mu\frac{\bar{r}}{r} + \bar{B}
$$

<span style="color:red">← B̄ is a constant of integration</span>

Take the dot product from the left with $\bar{r}$

$$
\bar{r}\cdot\left(\dot{\bar{r}}\times\bar{h}\right) = \frac{\mu}{r}\underbrace{\bar{r}\cdot\bar{r}}_{\textcolor{red}{r^2}} + \bar{r}\cdot\bar{B}
$$

recall $\bar{A}\cdot\left(\bar{B}\times\bar{C}\right) = \left(\bar{A}\times\bar{B}\right)\cdot\bar{C}$

$$
\underbrace{\underbrace{\left(\bar{r}\times\dot{\bar{r}}\right)}_{\textcolor{red}{\bar{h}}}\cdot\bar{h}}_{\textcolor{red}{h^{2}}} = \frac{\mu}{r}r^{2} + \bar{r}\cdot\bar{B}
$$

$$
\textcolor{red}{\bar{r}\cdot\bar{B}}
$$

![[2026-08-31 fig2.svg]]

$$
\textcolor{red}{rB\cos\theta}
$$

$$
h^{2} = \mu r + rB\cos\theta
$$

$$
h^{2} = r\left(\mu + B\cos\theta\right)
$$

$$
\frac{h^{2}}{\mu} = r\left(1 + \frac{B}{\mu}\cos\theta\right)
$$

$$
r = \frac{\dfrac{h^{2}}{\mu}}{1 + \dfrac{B}{\mu}\cos\theta}
$$

← Two body trajectory equation in polar coordinates.

Recall from geometry that the general equation of a cone section in polar coordinates…

$$
r = \frac{p}{1+e\cos\theta}
$$

where $\theta$ is defined as the angle between $\bar{r}$ and the point on the ellipse closest to the focus at the origin.

$p$ is the semi-latus rectum (semi-parameter)
$e$ is the eccentricity

The trajectory equation from before is clearly the same form…

$$
\boxed{p = \frac{h^{2}}{\mu}} \qquad e = \frac{B}{\mu} \ \Rightarrow\ \text{define a constant vector}
$$

$$
\bar{e} = \frac{1}{\mu}\bar{B} \qquad \left(\text{eccentricity vector}\right)
$$

$$
\bar{e} = \frac{1}{\mu}\left(\dot{\bar{r}}\times\bar{h} - \mu\frac{\bar{r}}{r}\right) \ \to\ \text{constant}
$$

Thus…

$$
r = \frac{p}{1+e\cos\theta}
$$

orbits for two-body problem are conic sections

There are four types of (non-degenerate) conic sections

$$
\begin{array}{ll}
e = 0 & \text{circle}\\
0 < e < 1 & \text{ellipse}\\
e = 1 & \text{parabola}\\
e > 1 & \text{hyperbola}
\end{array}
$$

![[2026-08-31 fig3.svg]]

### Conic Sections

A conic section or conic is the curve formed by the intersection of a plane with a cone. We assume a right-circular cone…

![[2026-08-31 fig4.svg]]

You can also write a conic as the solution to the quadratic equation in two variables…

$$
Ax^{2} + Bxy + Cy^{2} + Dx + Ey + F = 0
$$

$$
\frac{\left(x-x_c\right)^{2}}{a^{2}} + \frac{\left(y-y_c\right)^{2}}{b^{2}} = 0
$$

Note: Planes that pass through the vertex of the cone form the degenerate conics, which do occasionally occur.

In polar coordinates, we have $r = \dfrac{p}{1+e\cos\theta}$

↳ which is related to Cartesian coordinates $\bar{r} = hy$

$$
r^{2} = x^{2}+y^{2} \qquad x = r\cos\theta \qquad y = r\sin\theta \qquad \left(\text{in perifocal form}\right)
$$

There are a few key geometric relations you should know…

#### Circle

$e = 0$

![[2026-08-31 fig5.svg]]

$$
e = 0 \qquad r = a = p
$$

$a$ = semi-major axis
$b$ = semi-minor axis

#### ellipse

$0 < e < 1$

![[2026-08-31 fig6.svg]]

$$
e = \frac{c}{a}
$$

# 2026-09-14

*Source: [[09-14-2026 - om rough notes.pdf]] · Refined: [[2026-09-14 refined notes]]*

### ellipse

$0 < e < 1$

![[2026-09-14 fig1.svg]]

$$
e = \frac{c}{a}
$$

### Parabola

![[2026-09-14 fig2.svg]]

$$
a = \infty
$$

### Hyperbola

![[2026-09-14 fig3.svg]]

Now let's look at the ellipse again

![[2026-09-14 fig4.svg]]

$$
c + r_p = a
$$

$$
ea + r_p = a \ \Rightarrow\ \boxed{\begin{aligned} r_p &= a\left(1-e\right)\\ r_a &= a\left(1+e\right)\end{aligned}}
$$

Also…

$$
r_a + r_p = 2a \qquad r_a - r_p = 2c \qquad e = \frac{c}{a} = \frac{2c}{2a} = \boxed{\frac{r_a - r_p}{r_a + r_p} = e}
$$

and…

$$
r = \frac{p}{1+e\cos\theta} \qquad \begin{array}{l}\text{periapsis } \theta = 0^{\circ}\\ \text{apoapsis } \theta = 180^{\circ}\end{array} \ \Rightarrow\ \boxed{r_p = \frac{p}{1+e}} \qquad \boxed{r_a = \frac{p}{1-e}}
$$

Finally…

$$
r_p = \frac{p}{1+e} = a\left(1-e\right) \ \rightarrow\ p = a\left(1-e\right)\left(1+e\right)
$$

$$
\boxed{p = a\left(1-e^2\right)}
$$

We can also relate specific energy to the semi-major axis:

$$
\textcolor{red}{h = r_p v_p \cos\gamma}
$$

At periapsis…

$$
\varepsilon = \frac{v_p^2}{2} - \frac{\mu}{r_p} = \frac{v_p^2 r_p^2}{2r_p^2} - \frac{2\mu r_p}{2r_p^2} = \frac{v_p^2 r_p^2 - 2\mu r_p}{2r_p^2} = \frac{h^2 - 2\mu r_p}{2r_p^2}
$$

$$
p = \frac{h^2}{\mu} \ \rightarrow\ h^2 = p\mu
$$

$$
\varepsilon = \frac{\mu p - 2\mu r_p}{2r_p^2} = \mu\left(\frac{p - 2r_p}{2r_p^2}\right) \qquad p = r_p + er_p
$$

$$
= \mu\left(\frac{r_p + er_p - 2r_p}{2r_p^2}\right) = \mu\left(\frac{r_p\left(e-1\right)}{2r_p^2}\right)
$$

$$
\varepsilon = \mu\left(\frac{e-1}{2r_p}\right) = -\mu\left(\frac{1-e}{2r_p}\right)
$$

recall that $r_p = a\left(1-e\right)$ → substitute

$$
\varepsilon = -\mu\left(\frac{\textcolor{red}{\cancel{\textcolor{black}{1-e}}}}{2a\left(\textcolor{red}{\cancel{\textcolor{black}{1-e}}}\right)}\right) = \frac{-\mu}{2a} \qquad \text{Thus,} \qquad \boxed{\varepsilon = \frac{-\mu}{2a}}
$$

lets take a look at the specific angular momentum.

$$
h = rv\cos\left(\gamma\right)
$$

Then, $h = r\,r\dot{\theta} = r^2\dfrac{d\theta}{dt}$

![[2026-09-14 fig5.svg]]

$$
v\cos\gamma = r\dot{\theta}
$$

$$
dA = \frac{1}{2}r\,r\,d\theta
$$

$$
2dA = r^2\,d\theta
$$

$$
h = 2\frac{dA}{dt}
$$

$$
dt = \frac{2}{h}dA \quad \longleftarrow \text{Kepler's Second Law}
$$

integrate…

$$
\int dt = \int \frac{2}{h}\,dA
$$

$$
P = \frac{2}{h}A \qquad \text{Area of an ellipse: } A = \pi ab
$$

<span style="color:red">↑ Period</span>

$$
b = \sqrt{a^2 - c^2}
$$

$$
c = ae
$$

$$
b = \sqrt{a^2 - a^2e^2}
$$

$$
b = \sqrt{a^2\left(1-e^2\right)}
$$

$$
b = \sqrt{ap}
$$

Thus…

$$
P = \frac{2\pi a\sqrt{ap}}{h}
$$

$$
P = \frac{2\pi a^{3/2}\sqrt{p}}{h} \qquad h = \sqrt{\mu p} \qquad \frac{\sqrt{p}}{h} = \frac{1}{\sqrt{\mu}}
$$

$$
\boxed{P = 2\pi\sqrt{\frac{a^3}{\mu}}} \qquad \text{Period of orbit — Kepler's third Law}
$$

Note: Proof could show up on a test!

### Velocity for a circular orbit

$$
e = 0 \qquad r = p = a
$$

$$
\varepsilon = \frac{v^2}{2} - \frac{\mu}{r} = -\frac{\mu}{2a} \ \rightarrow\ \frac{v^2}{2} - \frac{\mu}{a} = -\frac{\mu}{2a} \ \rightarrow\ \frac{v^2}{2} = \frac{2\mu}{2a} - \frac{\mu}{2a}
$$

$$
\text{Thus…} \quad \boxed{v_c = \sqrt{\frac{\mu}{a}} = \sqrt{\frac{\mu}{r}}}
$$

**Example:** The ISS is in a ~410 km circular orbit about earth. what is the orbital speed, specific energy, period, and spec. ang. mom.

A circular orbit $\quad e = 0 \quad r_c = a = p = \text{const.}$

$$
r_c = \underbrace{6378\ \text{km}}_{r_{\text{earth}}} + 410\ \text{km} = 6788\ \text{km} \qquad \mu = 3.986\times10^{5}\ \tfrac{\text{km}^3}{\text{s}^2}
$$

Speed: $\quad v_c = \sqrt{\dfrac{\mu}{r}} = 7.663\ \tfrac{\text{km}}{\text{s}}$

Specific energy: $\quad \varepsilon = -\dfrac{\mu}{2r_c} = -29.36\ \tfrac{\text{km}^2}{\text{s}^2}$

Period: $\quad P = 2\pi\sqrt{\dfrac{a^3}{\mu}} = 5{,}566\ \text{sec}$ or $92.76\ \text{min}$

Specific ang. mom. $\quad h = rv\cos\gamma = r_c v_c = 5.2\times10^{4}\ \tfrac{\text{km}^2}{\text{s}}$

---

**Example:** on march 10th, 2006 the mars reconnassance orbiter (MRO) performed a propulsive manuever to insert into a highly ellyptical orbit around mars. This was the beginning of a period of aerobraking. This initial orbit had an appoapsis of 45,000 km and periopsis at 450 km.
what is the orbit semi-major axis, ecc, period, and speed…

![[2026-09-14 fig6.svg]]

Compute radii:

$$
r_a = 3{,}389\ \text{km} + 45{,}000 = 48{,}389\ \text{km}
$$

$$
r_p = 3{,}389\ \text{km} + 450 = 3{,}819\ \text{km}
$$

Semi-major: $\quad a = \dfrac{r_a + r_p}{2} = 26{,}104\ \text{km}$

eccentricity: $\quad e = \dfrac{r_a - r_p}{r_a + r_p} = 0.85$

Period: $\quad P = 2\pi\sqrt{\dfrac{a^3}{\mu}} = 1.277\times10^{5}\ \text{sec} = 35.48\ \text{hr}$

Speed at periapsis: $\quad$ Method #1: $\ \varepsilon = -\dfrac{\mu}{2a} = \dfrac{v_p^2}{2} - \dfrac{\mu}{r_p} \ \rightarrow\ v_p = 4.57\ \tfrac{\text{km}}{\text{s}}$

Method #2:

$$
p = r_p\left(1+e\right) \qquad h = \sqrt{\mu p} = v_p r_p \qquad v_p = \sqrt{\frac{\mu\left(1+e\right)}{r_p}} = 4.57\ \tfrac{\text{km}}{\text{s}}
$$

---

We have just considered examples of circular and elliptical orbits.

- If we imagine an elliptical orbit which apoasis is stretched further until reaching infinity

$$
\varepsilon = -\frac{\mu}{2a} = -\frac{\mu}{2\infty} = 0
$$

more over…

$$
\varepsilon = \frac{v^2}{2} - \frac{\mu}{r} = 0
$$

as $r \rightarrow \infty$ … $\varepsilon = \dfrac{v^2}{2} \rightarrow 0$ thus, $v \rightarrow 0$

$v = 0$ @ $r_\infty$ for a parabolic orbit

$$
\frac{v^2}{2} - \frac{\mu}{r} = 0 \ \rightarrow\ \frac{v^2}{2} = \frac{\mu}{r}
$$

$$
\boxed{v_{esc} = \sqrt{\frac{2\mu}{r}}} \ \rightarrow\ \text{escape velocity}
$$

If $v < v_{esc} \rightarrow \varepsilon < 0 \rightarrow$ closed orbit
$v > v_{esc} \rightarrow \varepsilon > 0 \rightarrow$ open orbit

✱Note… We rarely encounter purely parabolic orbits

If we reach $r_\infty$ with some velocity, then we must be in a hyperbolic orbit…

![[2026-09-14 fig7.svg]]

$$
\sin\left(\frac{\delta}{2}\right) = \frac{a}{c} \qquad e = \sqrt{1 + \frac{b^2}{a^2}}
$$

$$
a^2e^2 = a^2 + b^2 = c^2
$$

Thus, $c = ae$

and $\ \sin\left(\dfrac{\delta}{2}\right) = \dfrac{a}{ae} = \dfrac{1}{e}$

Consider the speed for away from the central body

$$
\varepsilon = \frac{v^2}{2} - \frac{\mu}{r} = \frac{v_\infty^2}{2} - \overset{\textcolor{red}{0}}{\textcolor{red}{\cancel{\textcolor{black}{\frac{\mu}{\infty}}}}} = \frac{v_\infty^2}{2} \ \Rightarrow\ \varepsilon = \frac{v_\infty^2}{2} > 0
$$

![[2026-09-14 fig8.svg]]

$$
\Delta = \text{miss distance}
$$

$$
\bar{h} = \bar{r}\times\bar{v} = v_\infty \Delta\,\hat{h}
$$

$$
h = v_\infty \Delta
$$

**Example:** Consider a spacecraft performing a flyby of venus, on approach it has a hyperbolic excess speed of $v_\infty = 3.5\ \tfrac{\text{km}}{\text{s}}$ and a miss distance of $\Delta = 30{,}000$ km.

Find specific energy, specific angular momentum, periopsis radius, and turn angle.

![[2026-09-14 fig9.svg]]

$\varepsilon = \dfrac{v_\infty^2}{2} =$ <mark style="background:#ffec99">6.125 km²/s²</mark>

$h = v_\infty\Delta =$ <mark style="background:#ffec99">105,000 km²/s</mark>

$\mu = 3.257\times10^{5}\ \tfrac{\text{km}^3}{\text{s}^2}$

$\varepsilon = -\dfrac{\mu}{2a} \ \rightarrow\ a = -\dfrac{\mu}{2\varepsilon} = -2.66\times10^{4}\ \text{km}$

$$
p = \frac{h^2}{\mu} = a\left(1-e^2\right) = 3.385\times10^{4}\ \text{km}
$$

$$
\downarrow
$$

$$
e = \sqrt{1 - \frac{p}{a}} \ \rightarrow\ e = 1.508
$$

$r_p = a\left(1-e\right) =$ <mark style="background:#ffec99">13,500 km</mark>

$\sin\left(\dfrac{\delta}{2}\right) = \dfrac{1}{e} \ \rightarrow\ \delta = 2\sin^{-1}\left(\dfrac{1}{e}\right) =$ <mark style="background:#ffec99">83 deg</mark>

### Orbital elements…

Two body orbits follow the path of a conic section.
This is a planar trajectory through space

We can define the shape and orientation of a two-body conic using the orbital elements

6 classical orbital elements that describe the shape and orientation of an orbit relative to a convenient refrence frame

- Let $\langle \hat{\imath}, \hat{\jmath}, \hat{k} \rangle$ be the basis for this inertial frame.

$a$: semi-major axis (size of orbit)

$e$: eccentricity (shape)

$i$: inclination — angle between $\hat{k}$ and the orbit's $\bar{h}$.

$\Omega$: right ascention of the ascending Node (RAAN) — angle î–ĵ plane between $\hat{\imath}$ and where the orbit passes from negative to positive z-values.

$\omega$: argument of periopsis — angle in the plane of the orbit between the ascending node and the periopsis (Measured in the direction of orbit)

$T$: time of periopsis passage (Also called true anomoly at epoch)

### Reference Frames

The most important inertial frame for astrodynamics is:

ICRF (Inertial Celestial Refrence Frame)

The international celestial refrence system is ICRS

✱ we define ICRF from ICRS

The origin is at the Solar system's barycenter (SSB) and its axes are fixed relative to distant objects (quasars)

↳ refrence sources are the objects in space

ICRF (Realization) of ICRS (specification)

The alignment of ICRS axes was chosen to be such that:

"The principle plane should be as near as possible to the mean equator at J200.0 and the origin in this principle plane be as near to dynamical equinox at J200"

↓
z-axis (defines the principle plane): perpendicular to Earth's equatorial plane

x-axis: ascending node of the eclyptic plane at equatorial plane

y-axis: Complete R.H.S

While the axis are tied to distant sources, the initial alignment was selected based on the following dynamical frame at J2000 (No longer perfectly aligned)

Important: Since both planes (equatorial and ellyptical) are moving, you must specify an epoch at which the frame was generated

---

ICRF specifies the "usual" direction of the coordinate axes for inertial frames used in spacecraft and astronomy

we say things like Earth-Centered Inertial (ECI) … etc

↳ We usually mean that the ICRF axes are moved of the specified central body.

The other common frame is Earth-Centered-Earth-Fixed (ECEF), with origin at center of earth and coordinate axis rigidly Fixed.

![[2026-09-14 fig10.svg]]

$$
\text{ERA} = \text{GMST} + \varepsilon_{\text{prec}} \quad \longleftarrow \text{precession of equinoxes}
$$

↑ Greenwich mean Sideral time (Angle) <span style="color:red">(15 degrees per hour)</span>

### Solar and Sideral time

Solar time: based on the time for the sun to return to a refrence meridian

↓ in mean solar time: 1 day = 24 hrs = <u>86,400 s</u>

length of an SI second is 9,192,631,700 periods of radiation of Cesium-133.

↓ Selected for 86,400 sec day in the year 1900.

### Sideral time:

based on time to return equinox to refrence meridian

### Atomic time and civil time

int. Atomic time (TAI): Continuous time scale based on the SI Second

Civil time (UTC): Adjustment of TAI by an integer number of leap seconds to keep UTC with 0.9 sec of UT1 (based on ERA)

### Canonical units

Canonical units normalize "regular units" (eg. km, km/s) to quantities that are of a similar magnitude and sometimes lead to better numerical performance when working in limited precision.

### Procedure:

1. Pick a refrence distance: distance unit (DU)
   a. earth orbit $\ 1\text{DU} = R_e = 6378$ km
   b. Sun orbit $\ 1\text{DU} = 1\text{AU} = 1.496\times10^{8}$ km
2. Define $\mu = \dfrac{\text{DU}^3}{\text{TU}^2}$ ← This sets TU
3. Compute TU → $1\text{TU} = \sqrt{\dfrac{1\text{DU}^3}{\mu}}$ $\quad$ eg. earth: TU = 807 sec

### The Perifocal Frame

The perifocal frame is one of the most common frames we will use this semester.

↳ Origin is at the focus (location of central body), with x-axis pointing towards the periopsis.

Recall from before:

![[2026-09-14 fig11.svg]]

$$
\bar{r}\cdot\bar{B} = rB\cos\theta \qquad \bar{B} = \dot{\bar{r}}\times\bar{h} - \mu\frac{\bar{r}}{r}
$$

then we said $e = \dfrac{B}{\mu}$ →

$$
\bar{e} = \frac{1}{\mu}\bar{B} = \frac{1}{\mu}\left(\dot{\bar{r}}\times\bar{h} - \mu\frac{\bar{r}}{r}\right)
$$

![[2026-09-14 fig12.svg]]

$$
\bar{r}\cdot\bar{e} = re\cos\theta
$$

and we observed that periopsis occurs at $\theta = 0^{\circ}$

<span style="color:red">✱IMPORTANT: STUDY THIS</span>

therefore, $\bar{e}$ points from the focus towards periopsis and is the x-axis.

Define $\hat{p}$ as the unit vector in the perifocal frame in the x-direction

$$
\hat{p} = \frac{\bar{e}}{\left\|\bar{e}\right\|} = \frac{\bar{e}}{e}
$$

Define $\hat{w}$ as normal to the orbit plane, positive in the direction of the specific angular momentum.

$$
\hat{w} = \frac{\bar{h}}{\left\|\bar{h}\right\|} = \frac{\bar{h}}{h}
$$

let $\hat{q}$ complete the right hand system (RHS)

$$
\hat{q} = \hat{w}\times\hat{p}
$$

![[2026-09-14 fig13.svg]]

$$
\bar{r} = x\hat{p} + y\hat{q} \qquad x = r\cos\theta\ ,\ y = r\sin\theta\ ,\ z = 0
$$

$$
R_I^P = \left[\hat{p}, \hat{q}, \hat{w}\right] \ \rightarrow\ \text{from } P \text{ to } I
$$

$$
R_P^I = \begin{bmatrix}\hat{p}^T\\ \hat{q}^T\\ \hat{w}^T\end{bmatrix} \ \rightarrow\ \text{from } I \text{ to } P
$$
# 2026-09-28

*Source: [[9-28-2026 - om rough notes.pdf]] · Refined: [[2026-09-28 refined notes]]*

Recall from before:

$$
R_I^P = \left[\hat{p}, \hat{q}, \hat{w}\right] \ \rightarrow\ \text{from } P \text{ to } I
$$

$$
R_P^I = \begin{bmatrix}\hat{p}^T\\ \hat{q}^T\\ \hat{w}^T\end{bmatrix} \ \rightarrow\ \text{from } I \text{ to } P
$$

We can also build perifocal frame from three of the classical orbital elements: $i,\ \Omega,\ \omega$

This involves a 3-1-3 Euler angle sequence

$$
R_P^I = R_3(\omega)\,R_1(i)\,R_3(\Omega)
$$

or

$$
R_I^P = \left(R_P^I\right)^T = R_3^T(\Omega)\,R_1^T(i)\,R_3^T(\omega) = R_3(-\Omega)\,R_1(-i)\,R_3(-\omega)
$$

In the perifocal frame, the position is:

$$
\bar{r} = r\cos\theta\,\hat{p} + r\sin\theta\,\hat{q}
$$

such that the velocity is

$$
\bar{v} = \left[\dot{r}\cos\theta - r\dot\theta\sin\theta\right]\hat{p} + \left[\dot{r}\sin\theta + r\dot\theta\cos\theta\right]\hat{q}
$$

Look at $\dot r$

$$
r = \frac{p}{1+e\cos\theta} = p\left(1+e\cos\theta\right)^{-1}
$$

$$
\dot r = -p\left(1+e\cos\theta\right)^{-2}\left(-e\sin\theta\right)\left(\dot\theta\right)
$$

$$
\dot r = \frac{p}{\left(1+e\cos\theta\right)\left(1+e\cos\theta\right)}\cdot e\sin\theta\left(\frac{h}{r^2}\right)
$$

> [!aside]
> Aside to get $\dot\theta$
>
> $$h = rv\cos\gamma$$
>
> $$h = rv_\perp = r\left(r\dot\theta\right)$$
>
> $$\dot\theta = \frac{h}{r^2}$$

$$
\dot r = r\left(\frac{r}{p}\right)e\sin\theta\left(\frac{h}{r^2}\right)
$$

$$
\dot r = \frac{eh}{p}\sin\theta \qquad \text{recall, } p = \frac{h^2}{\mu}
$$

$$
\boxed{\dot r = \frac{e\mu}{h}\sin\theta}
$$

look at $r\dot\theta$ $\rightarrow$ $r\dot\theta = \dfrac{h}{r}$ and $r = \dfrac{h^2/\mu}{1+e\cos\theta}$ $\rightarrow$ $\dfrac{1}{r} = \dfrac{\mu}{h^2}\left(1+e\cos\theta\right)$

Thus $\quad r\dot\theta = \dfrac{\mu}{h}\left(1+e\cos\theta\right)$

Substitute back in...

$$
\hat p:\quad \dot r\cos\theta - r\dot\theta\sin\theta = \left(\frac{e\mu}{h}\sin\theta\right)\left(\cos\theta\right) - \left(\frac{\mu}{h}\right)\left(1+e\cos\theta\right)\left(\sin\theta\right) = -\frac{\mu}{h}\sin\theta\ \hat p
$$

$$
\hat q:\quad \dot r\sin\theta + r\dot\theta\cos\theta = \frac{e\mu}{h}\sin^2\theta + \left(\frac{\mu}{h}\right)\left(1+e\cos\theta\right)\cos\theta = \frac{\mu}{h}\left(e+\cos\theta\right)\ \hat q
$$

Thus,

$$
\boxed{\bar v = \dot{\bar r} = \left(-\frac{\mu}{h}\sin\theta\right)\hat p + \left(\frac{\mu}{h}\left(e+\cos\theta\right)\right)\hat q} \qquad \text{equation of a circle}
$$

### The Orbital Hodograph

The hodograph is the locus of points (the curve) traced out by the tip of the vector while keeping the tail fixed at the origin.

The orbital Hodograph is always a perfect circle for all types of two-body orbits: Circular, elliptical, hyperbolic, etc.

To see this more clearly

$$
\bar v = \left(-\frac{\mu}{h}\sin\theta\right)\hat p + \left[\frac{\mu}{h}\left(e+\cos\theta\right)\right]\hat q
$$

$$
\bar v_p = \begin{bmatrix}0\\ \dfrac{\mu}{h}e\\ 0\end{bmatrix} + \frac{\mu}{h}\begin{bmatrix}-\sin\theta\\ \cos\theta\\ 0\end{bmatrix}
$$

$\underset{\textcolor{purple}{\uparrow}}{\text{Constant offset}}\qquad \underset{\textcolor{purple}{\uparrow}}{\text{circle of radius }\mu/h}$

![[2026-09-28 fig1.svg]]

$$
R = \frac{\mu}{h}\ ,\qquad \bar c_h = \frac{\mu}{h}e\,\hat q
$$

$$
\tan\left(\beta\right) = \frac{\dfrac{\mu}{h}\sin\theta}{\dfrac{\mu}{h}\left(e+\cos\theta\right)}
$$

$$
\boxed{\beta = \frac{\sin\theta}{e+\cos\theta}}
$$

<span style="color:#1a73e8">$\theta$: true anomaly</span> $\qquad$ <span style="color:red">$\beta$: heading angle</span>

### From the Hodograph back to the orbit

We can always go from the orbital Hodograph to the orbit

$$
R\ \text{and}\ \bar c_h \ \longrightarrow\ \theta,\ \gamma,\ \dots\ \text{etc}
$$

Recall $\bar e = e\hat p$ and $\hat q\times\hat w = \hat p$

$$
\frac{\bar c_h}{R} = \frac{\dfrac{\mu}{h}e\hat q}{\dfrac{\mu}{h}} = e\hat q \qquad \bar e = e\hat p = e\hat q\times\hat w
$$

$$
\boxed{\bar e = \frac{1}{R}\bar c_h\times\hat w}
$$

Now, consider the geometry of the hodograph

![[2026-09-28 fig2.svg]]

Defining $\bar s$ to be the vector from the hodograph center to the tip of the velocity vector

$$
\bar v = \bar c_h + \bar s \qquad \bar s = \bar v - \bar c_h
$$

What is the projection of $\bar s$ onto $\hat r$?

$$
\bar r\cdot\bar s = \bar r\cdot\left(\bar v-\bar c_h\right) = \underbrace{\bar r\cdot\bar v}_{\textcolor{red}{r\dot r}} - \bar r\cdot\bar c_h
$$

$$
\bar r\cdot\bar s = r\dot r - \bar r\cdot\left(\frac{\mu}{h}e\hat q\right) = r\dot r - \frac{\mu}{h}e\left(\bar r\cdot\hat q\right) \qquad \textcolor{red}{\bar r\cdot\hat q = r\sin\theta}
$$

$$
\bar r\cdot\bar s = r\dot r - \frac{\mu}{h}e\left(r\sin\theta\right)
$$

$$
= r\left(\underbrace{\dot r - \frac{\mu}{h}e\sin\theta}_{\textcolor{purple}{=\ 0,\ \text{since }\dot r=\frac{e\mu}{h}\sin\theta}}\right)
$$

Thus, $\bar r\cdot\bar s = 0$ (orthogonal)

So, $\bar s$ is the local horizontal

So, the angle between $\bar v$ and $\bar s$ is $\gamma$ (flight path angle)

Recall again

$$
R = \frac{\mu}{h}\ ,\qquad \bar c_h = \frac{\mu}{h}e\hat q = Re\hat q
$$

We can tell the type of orbit by looking at the hodograph.

### Spacecraft Position as a function of time

Kepler's eq: Relates time and angular displacement around an orbit.

Kepler's problem: Task of finding the location of a body in orbit after a certain amount of time

We can develop these ideas geometrically: Begin with Kepler's $2^{\text{nd}}$ Law.

![[2026-09-28 fig3.svg]]

$$
\frac{t_0-t}{P} = \frac{A}{\pi a b} \qquad\qquad \frac{t_0-t}{A} = \frac{P}{\pi a b}
$$

![[2026-09-28 fig4.svg]]

$E$: eccentric anomaly

$$
A_2 = \frac{ab}{2}\left(e-\cos\left(\varepsilon\right)\right)\sin\left(\varepsilon\right) \qquad\qquad A_{PCB} = \frac{ab}{2}\left(\varepsilon-\cos\left(\varepsilon\right)\sin\left(\varepsilon\right)\right)
$$

$$
A_1 = A_{PCB}-A_2 = \frac{ab}{2}\left(\varepsilon-e\sin\varepsilon\right)
$$

Plug back in $\quad \dfrac{t_0-t}{A} = \dfrac{P}{\pi ab}$

$$
\frac{2\left(t-t_0\right)}{ab\left(\varepsilon-e\sin\varepsilon\right)} = \frac{P}{\pi ab}
$$

$$
\frac{2\pi}{P}\left(t-t_0\right) = \varepsilon - e\sin\left(\varepsilon\right)
$$

Apply Kepler's 3rd Law $\ P = 2\pi\sqrt{\dfrac{a^3}{\mu}}$

$$
\underbrace{\sqrt{\frac{\mu}{a^3}}\left(t-t_0\right)}_{\textcolor{red}{\text{mean anomaly}}} = E-e\sin\left(E\right)
$$

$$
\boxed{M = E-e\sin\left(E\right)} \qquad \text{Kepler's eq.}
$$

We recall the constant $\sqrt{\dfrac{\mu}{a^3}} = $ mean motion

$$
\boxed{n = \sqrt{\frac{\mu}{a^3}} \qquad M = n\left(t-t_0\right)}
$$

For this equation to be of much use, we need to relate true anomaly, $\theta$, to eccentric anomaly, $E$.

$$
\sin\theta = \frac{\sqrt{1-e^2}\sin\left(E\right)}{1-e\cos\left(E\right)} \qquad\qquad \cos\left(\theta\right) = \frac{\cos\left(E\right)-e}{1-e\cos\left(E\right)}
$$

$$
\sin\left(E\right) = \frac{\sqrt{1-e^2}\sin\left(\theta\right)}{1+e\cos\left(\theta\right)} \qquad\qquad \cos\left(E\right) = \frac{\cos\left(\theta\right)+e}{1+e\cos\theta}
$$

$$
\tan\left(\frac{E}{2}\right) = \sqrt{\frac{1-e}{1+e}}\tan\left(\frac{\theta}{2}\right)
$$

The direct application of Kepler's equation allows us to find the time required to travel between two points on orbit.

![[2026-09-28 fig5.svg]]

$$
M = E-e\sin\left(E\right)
$$

$$
M = n\left(t-t_0\right) = E-e\sin\left(E\right)
$$

$$
n\left(t_2-t_1\right) = \left(E_2-e\sin\left(E_2\right)\right)-\left(E_1-e\sin\left(E_1\right)\right)
$$

if we go through periapsis $k$ times...

![[2026-09-28 fig6.svg]]

$$
n\left(t_2-t_1\right) = 2\pi k + \left(E_2-e\sin\left(E_2\right)\right)-\left(E_1-e\sin\left(E_1\right)\right)
$$

$$
n = \sqrt{\frac{\mu}{a^3}}
$$

$$
\left(t_2-t_1\right) = \sqrt{\frac{a^3}{\mu}}\left(2\pi k + \left(E_2-e\sin E_2\right)-\left(E_1-e\sin E_1\right)\right)
$$

**Example:** Consider a spacecraft of altitude of 410 km at $r_p$ and $e=0.3$. How long from $15^\circ$ to $130^\circ$? $\Delta t$?

![[2026-09-28 fig7.svg]]

$$
\cos\left(E_1\right) = \frac{e+\cos\theta}{1+e\cos\theta}
$$

$$
E_1 = 0.1926\ \text{rad} \qquad E_2 = 2.0094\ \text{rad}
$$

$$
r_p = h + r_e = 6378\ \text{km}+410\ \text{km} = 6788\ \text{km}
$$

$$
r_p = a\left(1-e\right)\ \rightarrow\ a = 9697.1\ \text{km}
$$

$$
t_2-t_1 = \sqrt{\frac{a^3}{\mu}}\left[\left(E_2-e\sin E_2\right)-\left(E_1-e\sin E_1\right)\right]
$$

$$
\boxed{\Delta t = 2424\ \text{sec or } 40.4\ \text{min}}
$$

### Kepler's problem

Kepler's problem is the task of finding the location of a body in orbit after time has passed

(solve Kepler's eq) $\quad M = n\left(t-t_0\right) = E-e\sin\left(E\right)$

This is a transcendental function (Non-algebraic)

So, in general we must use a numerical Method.

The most common solution uses a Newton-Raphson iteration scheme.

Therefore, lets rewrite Kepler's eq...

$$
F\left(E\right) = E-e\sin\left(E\right)-M = 0
$$

Assume we have a good initial guess of $E$

$$
E = E_n+\delta_n\ ,\ \text{where } \delta_n \text{ is small}
$$

We can take a taylor series expansion...

$$
F\left(E\right) = F\left(E_n+\delta_n\right) = F\left(E_n\right) + F'\left(E_n\right)\delta_n + \underbrace{\tfrac{1}{2}F''\left(E_n\right)\delta_n^2\ \dots}_{\textcolor{red}{\text{ignore}}}
$$

The only first order term is $\delta_n$

$$
0 = F\left(E\right) \approx F\left(E_n\right) + F'\left(E_n\right)\delta_n
$$

$$
F'\left(E_n\right)\delta_n = -F\left(E_n\right)
$$

$$
\delta_n = -\frac{F\left(E_n\right)}{F'\left(E_n\right)} \qquad \begin{aligned}F\left(E_n\right) &= E_n-e\sin\left(E_n\right)-M\\ F'\left(E_n\right) &= 1-e\cos\left(E_n\right)\end{aligned}
$$

$$
\delta_n = -\frac{E_n-e\sin\left(E_n\right)-M}{1-e\cos\left(E_n\right)} = \frac{M-E_n+e\sin\left(E_n\right)}{1-e\cos\left(E_n\right)}
$$

Thus, $E_{n+1} = E_n+\delta_n$

The trick is to find a good initial guess for $E_0$

for a circular orbit ($e=0$) $\rightarrow$ $M=E$

Assume we've already reduced mean anomaly to $-2\pi<M<2\pi$

A good initial guess of $E_0$ is

$$
E_0 = \begin{cases}M-e\ , & -\pi<M<0\ \text{or}\ M>\pi\\ M+e\ , & \text{otherwise}\end{cases}
$$

![[2026-09-28 fig8.svg]]

If the orbit is not an ellipse, we must use alternate formulations of Kepler's eq.

$$
t-t_0 = \frac{1}{2\sqrt\mu}\left[pD + \frac{1}{3}D^3\right] \qquad D = \sqrt p\,\tan\left(\frac{\theta}{2}\right)
$$

<span style="color:red">↑ Barker's eq. only for $e=1$</span>

**Hyperbolic.**

$$
t-t_0 = \sqrt{\frac{\left(-a\right)^3}{\mu}}\left(e\sinh\left(F\right)-F\right) \qquad \cosh\left(F\right) = \frac{e+\cos\theta}{1+e\cos\theta}
$$

Be careful, if numerically $e\rightarrow 1$

All of this may be avoided using Universal variables...

$\hookrightarrow$ we get a lot less intuitive insight.

### Universal variables

Recall $\ \varepsilon = \dfrac{v^2}{2}-\dfrac{\mu}{r} = -\dfrac{\mu}{2a}$

Some algebra will yield

$$
\dot r^2 = -\frac{\mu p}{r^2}+\frac{2\mu}{r}-\frac{\mu}{a}
$$

We'll now introduce a change of variables as a Sundman transformation.

$$
\frac{d\chi}{dt} = \frac{\sqrt\mu}{r} \ \rightarrow\ \chi \text{ is a new variable.}
$$

$$
\dot r^2 = \left(\frac{dr}{d\chi}\frac{d\chi}{dt}\right)^2 = \left(\frac{dr}{d\chi}\right)^2\frac{\mu}{r^2} = -\frac{\mu p}{r^2}+\frac{2\mu}{r}-\frac{\mu}{a}
$$

$$
\left(\frac{dr}{d\chi}\right)^2 = -p+2r-\frac{r^2}{a}
$$

$$
d\chi = \frac{dr}{\sqrt{-p+2r-\dfrac{r^2}{a}}}
$$

$\downarrow$ integrate

$$
\chi+C_0 = \sqrt a\,\sin^{-1}\left(\frac{r/a-1}{\sqrt{1-p/a}}\right) \ \longrightarrow\ p=a\left(1-e^2\right) \ \longrightarrow\ e=\sqrt{1-\frac{p}{a}}
$$

$$
r = a\left[1+e\sin\left(\frac{\chi+C_0}{\sqrt a}\right)\right]
$$

So, what is the meaning of $\chi$?

$$
r = a\left(1-e\cos\left(E\right)\right) \ \Rightarrow\ \sin\left(\frac{\chi+C_0}{\sqrt a}\right) = -\cos\left(E\right)
$$

> [!aside]
> $\sin\left(\alpha\right) = \cos\left(\frac{\pi}{2}\pm\alpha\right)$

$$
\sin\left(\frac{\chi+C_0}{\sqrt a}\right) = -\cos\left(\frac{\pi}{2}+\frac{\chi+C_0}{\sqrt a}\right) = -\cos\left(E\right)
$$

Thus, $\quad E = \dfrac{\pi}{2}+\dfrac{\chi+C_0}{\sqrt a}$

Let $\chi=0$ at $t_1 \ \rightarrow\ E_1 = \dfrac{\pi}{2}+\dfrac{C_0}{\sqrt a}$

Then, $\quad E = \dfrac{\chi}{\sqrt a}+E_1$

$$
\boxed{\chi = \sqrt a\left(E-E_1\right) \ \rightarrow\ \chi = \sqrt a\left(\Delta E\right)}
$$

Back to the main story...

Substitute into the def of $\dot\chi$

$$
\frac{d\chi}{dt} = \frac{\sqrt\mu}{r} \ \Rightarrow\ \sqrt\mu\,dt = r\,d\chi
$$

$$
\sqrt\mu\,dt = a\left[1+e\sin\left(\frac{\chi+C_0}{\sqrt a}\right)\right]d\chi
$$

Integrate... $\chi=0$ at $t_1$

$$
\Delta t\sqrt\mu = a\chi - ae\sqrt a\left(\cos\left(\frac{\chi+C_0}{\sqrt a}\right) - \cos\left(\frac{C_0}{\sqrt a}\right)\right)
$$

$$
\sqrt\mu\,\Delta t = a\left(\chi-\sqrt a\sin\left(\frac{\chi}{\sqrt a}\right)\right) + \frac{\bar r_1\cdot\bar v_1}{\sqrt\mu}a\left(1-\cos\left(\frac{\chi}{\sqrt a}\right)\right) + r_1\sqrt a\sin\left(\frac{\chi}{\sqrt a}\right)
$$

Apply to $r$...

$$
r = a + a\left[\frac{\bar r_1\cdot\bar v_1}{\sqrt{\mu a}}\sin\left(\frac{\chi}{\sqrt a}\right) + \left(\frac{r_1}{a}-1\right)\cos\left(\frac{\chi}{\sqrt a}\right)\right]
$$

Still have some problems when $a\rightarrow\infty$ or $a<0$

Define another new variable.

$$
z = \frac{\chi^2}{a} \ \rightarrow\ a = \frac{\chi^2}{z}
$$

> [!aside]
> $z = \dfrac{1}{a}\left(\sqrt a\,\Delta E\right)^2 = \left(\Delta E\right)^2$

such that

$$
\sqrt\mu\,\Delta t = \left[\frac{\sqrt z-\sin\sqrt z}{\sqrt{z^3}}\right]\chi^3 + \frac{\bar r_1\cdot\bar v_1}{\sqrt\mu}\chi^2\left[\frac{1-\cos\sqrt z}{z}\right] + \frac{r_1\chi\sin\left(\sqrt z\right)}{\sqrt z}
$$

$$
r = \frac{\chi^2}{z} + \frac{\bar r_1\cdot\bar v_1}{\sqrt\mu}\cdot\frac{\chi}{\sqrt z}\sin\left(\sqrt z\right) + r_1\cos\left(\sqrt z\right) - \frac{\chi^2}{z}\cos\sqrt z
$$

observe...

$$
C\left(z\right) = \frac{1-\cos\left(\sqrt z\right)}{z} = \frac{1-\cosh\left(\sqrt{-z}\right)}{-z} = \frac{1}{2!}-\frac{z}{4!}+\frac{z^2}{6!}-\frac{z^3}{8!}\dots = \sum_{k=0}^{\infty}\frac{\left(-z\right)^k}{\left(2k+2\right)!}
$$

$$
S\left(z\right) = \frac{\sqrt z-\sin\left(\sqrt z\right)}{\sqrt{z^3}} = \frac{\sinh\left(\sqrt{-z}\right)-\sqrt{-z}}{\sqrt{\left(-z\right)^3}} = \sum_{k=0}^{\infty}\frac{\left(-z\right)^k}{\left(2k+3\right)!}
$$

and Finally

$$
\boxed{\sqrt\mu\,\Delta t = \chi^3S + \frac{\bar r_1\cdot\bar v_1}{\sqrt\mu}\chi^2C + r_1\chi\left(1-zS\right)}
$$

$$
\boxed{r = \sqrt\mu\,\frac{dt}{d\chi} = \chi^2C + \frac{\bar r_1\cdot\bar v_1}{\sqrt\mu}\chi\left(1-zS\right) + r_1\left(1-zC\right)}
$$

at $\bar r_1,\bar v_1 \ \rightarrow\ \chi=0$ at $t_1$

Thus, the Kepler problem has $\Delta t=t_2-t_1$, and we know $t_2$

Use Newton-Raphson to update $\chi$

$$
\chi_{n+1} = \chi_n + \frac{\Delta t-\Delta t_n}{\left.\dfrac{dt}{d\chi}\right|_{\chi=\chi_n}}
$$

the only missing part is a good initial guess for $\chi$

for elliptical orbits: $\quad \sqrt{\dfrac{\mu}{a}}\left(t_2-t_1\right) = \chi$

in BMWS eq. 4-76 for hyperbolas

This all quickly converges, $t$ vs. $\chi$ curve is well-behaved.

Recall $\dfrac{dt}{d\chi} = \dfrac{r}{\sqrt\mu}$ $\leftarrow$ maximum at apoapsis, minimum at periapsis

![[2026-09-28 fig9.svg]]

![[2026-09-28 fig10.svg]]

**End of Material for Test 1**

### The Lagrange Coefficients ($f$ and $g$ functions)

Orbits are planar, and spanned by $\bar r$ and $\bar v$ at any given time

Thus, the position and velocity at any later time may be written as a linear combination of position and velocity at a reference time.

$$
\bar r = f\bar r_0+g\bar v_0
$$

$$
\bar v = \dot f\bar r_0+\dot g\bar v_0
$$

We can write position and Velocity in the perifocal frame

$$
\bar r = x\hat p+y\hat q \qquad \bar v = \dot{\bar r} = \dot x\hat p+\dot y\hat q
$$

$$
\bar h = \bar r\times\bar v = \left(x\hat p+y\hat q\right)\times\left(\dot x\hat p+\dot y\hat q\right) = \left(x\dot y-\dot x y\right)\hat w
$$

Let us now solve for $\hat p$ and $\hat q$ in the terms of $\bar r$ and $\bar v$ at the same reference time $t_0$

$$
\bar r_0 = x_0\hat p+y_0\hat q \ \rightarrow\ \hat q = \frac{1}{y_0}\bar r_0-\frac{x_0}{y_0}\hat p
$$

$$
\bar v_0 = \dot x_0\hat p+\dot y_0\hat q = \dot x_0\hat p+\dot y_0\left(\frac{1}{y_0}\bar r_0-\frac{x_0}{y_0}\hat p\right) = \left(\frac{\dot x_0y_0-\dot y_0x_0}{y_0}\right)\hat p+\frac{\dot y_0}{y_0}\bar r_0
$$

$$
\textcolor{red}{\dot x_0y_0-\dot y_0x_0 = -h}
$$

$$
\bar v_0 = -\frac{h}{y_0}\hat p+\frac{\dot y_0}{y_0}\bar r_0
$$

$$
\Rightarrow\ \frac{h}{y_0}\hat p = \frac{\dot y_0}{y_0}\bar r_0-\bar v_0 \ \Rightarrow\ \hat p = \frac{\dot y_0}{h}\bar r_0-\frac{y_0}{h}\bar v_0
$$

and

$$
\hat q = \frac{1}{y_0}\bar r_0-\frac{x_0}{y_0}\hat p = \frac{1}{y_0}\bar r_0-\frac{x_0}{y_0}\left(\frac{\dot y_0}{h}\bar r_0-\frac{y_0}{h}\bar v_0\right)
$$

Simplify to...

$$
\hat q = \frac{h-x_0\dot y_0}{y_0h}\bar r_0+\frac{x_0}{h}\bar v_0
$$

$$
\hat q = \frac{-\textcolor{red}{\cancel{\textcolor{black}{y_0}}}\dot x_0}{\textcolor{red}{\cancel{\textcolor{black}{y_0}}}h}\bar r_0+\frac{x_0}{h}\bar v_0 \ \rightarrow\ \hat q = -\frac{\dot x_0}{h}\bar r_0+\frac{x_0}{h}\bar v_0
$$

$$
\bar r = x\left(\frac{\dot y_0}{h}\bar r_0-\frac{y_0}{h}\bar v_0\right) - y\left(-\frac{\dot x_0}{h}\bar r_0+\frac{x_0}{h}\bar v_0\right)
$$

$$
\bar r = \left(\frac{x\dot y_0-y\dot x_0}{h}\right)\bar r_0+\left(\frac{-xy_0+yx_0}{h}\right)\bar v_0
$$

$$
\bar v = \left(\frac{\dot x\dot y_0-\dot y\dot x_0}{h}\right)\bar r_0+\left(\frac{-\dot xy_0+\dot yx_0}{h}\right)\bar v_0
$$

$$
\boxed{\begin{aligned}\bar r &= f\bar r_0+g\bar v_0\\ \bar v &= \dot f\bar r_0+\dot g\bar v_0\end{aligned}} \qquad \text{where} \qquad \begin{aligned}f &= \frac{x\dot y_0-y\dot x_0}{h} & g &= \frac{-xy_0+yx_0}{h}\\ \dot f &= \frac{\dot x\dot y_0-\dot y\dot x_0}{h} & \dot g &= \frac{-\dot xy_0+\dot yx_0}{h}\end{aligned}
$$

recall that $\bar h = \bar r\times\bar v$

$$
\bar h = \left(f\bar r_0+g\bar v_0\right)\times\left(\dot f\bar r_0+\dot g\bar v_0\right) = f\dot g\left(\bar r_0\times\bar v_0\right) + g\dot f\left(\bar v_0\times\bar r_0\right)
$$

$$
\bar h = \left(f\dot g-g\dot f\right)\left(\bar r_0\times\bar v_0\right) \qquad \bar h = \left(f\dot g-g\dot f\right)\bar h_0
$$

Thus, $\boxed{f\dot g-g\dot f = 1}$, thus $f,g,\dot f,\dot g$ are not independent

We can write $f,g,\dot f,\dot g$ in terms of $\Delta\theta,\ \Delta E,\ \chi$

$$
f = 1-\frac{a}{r_0}\left(1-\cos\left(\Delta E\right)\right) \qquad\qquad \dot f = -\sqrt\mu\,a\,\sin\left(\Delta E\right)
$$

$$
g = \Delta t-\sqrt{\frac{a^3}{\mu}}\left(\Delta E-\sin\left(\Delta E\right)\right) \qquad\qquad \dot g = 1-\frac{a}{r}\left(1-\cos\left(\Delta E\right)\right)
$$

$$
f = 1-\frac{\chi^2}{r_0}C \qquad\qquad \dot f = \frac{\sqrt\mu}{rr_0}\chi\left(zS-1\right)
$$

$$
g = \Delta t-\frac{\chi^3}{\sqrt\mu}S \qquad\qquad \dot g = 1-\frac{\chi^2}{r}C
$$

These let you propagate $\bar r_0$ and $\bar v_0$ directly.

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

# 2026-10-28

*Source: [[10-28-2026 - om rough notes.pdf]] · Refined: [[2026-10-28 refined notes]]*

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
\dot e = \textcolor{#1a73e8}{\underbrace{\textcolor{white}{\sqrt{\frac{p}{\mu}}}}_{\text{always positive}}}\left(\textcolor{red}{\overset{R=0}{\cancel{\textcolor{white}{R}}}}\sin\theta+\textcolor{#1a73e8}{\underbrace{\textcolor{white}{\left(-\frac{1}{2}\frac{\rho V^2}{\textcolor{purple}{\beta}}\right)}}_{\text{always negative}}}\textcolor{#1a73e8}{\underbrace{\textcolor{white}{\left(\cos\theta+\frac{e+\cos\theta}{1+e\cos\theta}\right)}}_{\text{Positive on average for } 0\leq e<1}}\right)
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
U = \textcolor{red}{\underbrace{\textcolor{white}{\frac{\mu}{R}}}_{\text{spherical}}}-\textcolor{red}{\underbrace{\textcolor{white}{\frac{\mu}{r}J_2\left(\frac{R_e}{r}\right)^2\left(3\sin^2\left(\phi\right)-1\right)}}_{\text{perturbation}}} \qquad\qquad \sin\left(\phi\right)=\frac{z}{r}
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
